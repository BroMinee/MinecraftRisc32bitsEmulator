import json
import os
import re
import shutil
import struct

FUNC_DIR = os.path.join(os.path.dirname(os.path.abspath(__file__)), "Computer", "data", "computer", "function")
PREDECODED_DIR = os.path.join(FUNC_DIR, "predecoded")

_may_error_cache = {}


def may_error(name):
    if name not in _may_error_cache:
        _may_error_cache[name] = _reaches_print_error(f"instruction/{name}", set())
    return _may_error_cache[name]


def _reaches_print_error(fn, seen):
    if fn in seen:
        return False
    seen.add(fn)
    path = os.path.join(FUNC_DIR, *fn.split("/")) + ".mcfunction"
    if not os.path.isfile(path):
        return False
    with open(path, encoding="utf-8") as f:
        src = "\n".join(l for l in f if not l.lstrip().startswith("#"))
    if "debug/print_error" in src:
        return True
    return any(_reaches_print_error(callee, seen)
               for callee in re.findall(r"function computer:([\w/.\-]+)", src))


def s32(v):
    return struct.unpack('>i', struct.pack('>I', v & 0xFFFFFFFF))[0]


def _sext(v, bits):
    v &= (1 << bits) - 1
    return v - (1 << bits) if v >> (bits - 1) else v


def _xload(field, reg):
    return f"data modify storage computer:cpu {field} set from storage computer:cpu x{reg}"


def _fload(field, reg):
    return f"data modify storage computer:cpu {field} set from storage computer:cpu f{reg}"


def _pc(pc_next):
    return f"data modify storage computer:cpu pc set value {s32(pc_next)}"


GUARD = "execute if score error stats matches 1.. run return 1"
# Placeholder for the number of instructions of the block after this one (0 in pc_<pc>), see emit_block
REST = "$REST"


def _call(name, pc_next, rd, setup, dest="x", side_effects=False):
    """Lines for `<dest>[rd] = instruction/<name>(...)` then `pc = pc_next`.

    dest is "x" (integer register), "f" (float register, f0 is writable) or
    None (no result, e.g. stores). side_effects keeps the call when rd is x0.
    """
    if dest == "x" and rd == 0 and not side_effects and not may_error(name):
        return [_pc(pc_next)]
    lines = list(setup)
    lines.append(f"function computer:instruction/{name}")
    if may_error(name):
        lines.append(GUARD)
    if dest == "f" or (dest == "x" and rd != 0):
        lines.append(f"data modify storage computer:cpu {dest}{rd} set from storage computer:alu result")
    lines.append(_pc(pc_next))
    return lines


def _fnode(reg):
    return {"type": "minecraft:storage", "storage": "computer:cpu", "path": f"f{reg}"}


def _float_formula(name, rs1, rs2, rs3=None):
    """Float number provider of instruction/<name>, same operations in the same order (so the same roundings)."""
    a, b = _fnode(rs1), _fnode(rs2)
    if name in ("fadd.s", "fmul.s"):
        return {"type": "minecraft:add" if name == "fadd.s" else "minecraft:mul", "inputs": [a, b]}
    if name in ("fsub.s", "fdiv.s"):
        return {"type": "minecraft:sub" if name == "fsub.s" else "minecraft:div", "left": a, "right": b}
    product = {"type": "minecraft:mul", "inputs": [a, b]}
    if name in ("fnmadd", "fnmsub"):
        product = {"type": "minecraft:negate", "input": product}
    if name in ("fmadd", "fnmsub"):
        return {"type": "minecraft:add", "inputs": [product, _fnode(rs3)]}
    return {"type": "minecraft:sub", "left": product, "right": _fnode(rs3)}  # fmsub, fnmadd


def _float_op(name, pc, rd, rs1, rs2, rs3=None):
    """Lines for f[rd] = instruction/<name>(f[rs1], f[rs2][, f[rs3]]) in one compute.

    A compute that fails (inf/NaN) writes 0.0f: on 0.0f, instruction/fast/float_slow runs instruction/<name>,
    which gives the same zero or prints the same error. Goes through computer:alu result when rd is a source."""
    sources = (rs1, rs2) if rs3 is None else (rs1, rs2, rs3)
    regs = ",".join(f'{k}:"f{r}"' for k, r in zip("abc", sources + (rs2,) * (3 - len(sources))))
    slow = f'function computer:instruction/fast/float_slow {{op:"{name}",{regs},rd:"f{rd}"}}'
    compute = f"compute default float {_json(_float_formula(name, *sources))}"
    if rd in sources:
        return [f"data modify storage computer:alu result set {compute}",
                f"execute if data storage computer:alu {{result:0.0f}} run {slow}",
                GUARD,
                f"data modify storage computer:cpu f{rd} set from storage computer:alu result",
                _pc(pc + 4)]
    return [f"data modify storage computer:cpu f{rd} set {compute}",
            f"execute if data storage computer:cpu {{f{rd}:0.0f}} run {slow}",
            GUARD,
            _pc(pc + 4)]


def _xnode(reg):
    return {"type": "minecraft:storage", "storage": "computer:cpu", "path": f"x{reg}"}


def _compute(provider):
    return f"compute default integer {_json(provider)}"


def _add_sub(pc, rd, rs1, rs2=None, imm=None, sub=False):
    """Lines for x[rd] = x[rs1] +/- (x[rs2] or imm), same results as alu/int/add and alu/int/sub.

    The plain number provider fails only on int32 overflow: then alu/int/<add|addi|sub>_overflow_regs computes
    the wrapped result with alu/int/add_overflow / sub_overflow. Goes through computer:alu result, so rd may
    be rs1."""
    rest = [_pc(pc + 4)]
    if rd == 0:
        return rest
    right_zero = imm == 0 if rs2 is None else rs2 == 0
    if right_zero:
        return ([f"data modify storage computer:cpu x{rd} set value 0"] if rs1 == 0 else
                [] if rs1 == rd else [_xload(f"x{rd}", rs1)]) + rest
    if rs1 == 0 and not sub:
        if rs2 is None:
            return [f"data modify storage computer:cpu x{rd} set value {imm}"] + rest
        return ([] if rs2 == rd else [_xload(f"x{rd}", rs2)]) + rest
    a = _xnode(rs1) if rs1 != 0 else 0
    b = _xnode(rs2) if rs2 is not None else imm
    fast = {"type": "minecraft:sub", "left": a, "right": b} if sub else {"type": "minecraft:add", "inputs": [a, b]}
    lines = [f"execute store success score _ok alu store result storage computer:alu result int 1 run {_compute(fast)}"]
    if rs2 is None:
        overflow = f'addi_overflow_regs {{a:"x{rs1}",imm:{imm}}}'
    else:
        overflow = f'{"sub" if sub else "add"}_overflow_regs {{a:"x{rs1}",b:"x{rs2}"}}'
    lines.append(f"execute if score _ok alu matches 0 run function computer:alu/int/{overflow}")
    lines.append(f"data modify storage computer:cpu x{rd} set from storage computer:alu result")
    return lines + rest


def _op_imm(pc, word):
    rd = (word >> 7) & 0x1F
    funct3 = (word >> 12) & 0x7
    rs1 = (word >> 15) & 0x1F
    imm = _sext(word >> 20, 12)
    funct7 = (word >> 25) & 0x7F
    shamt = imm & 0x1F
    load_rs1 = _xload("rs1_val", rs1)
    names = {0: "addi", 2: "slti", 3: "sltiu", 4: "xori", 6: "ori", 7: "andi"}
    if funct3 == 4 and imm == -1 and rd != 0:
        # not: -1 - x never overflows (MIN -> MAX, MAX -> MIN)
        provider = _json({"type": "minecraft:sub", "left": -1,
                          "right": {"type": "minecraft:storage", "storage": "computer:cpu", "path": f"x{rs1}"}})
        return (f"xori x{rd}, x{rs1}, -1",
                [f"data modify storage computer:cpu x{rd} set compute default integer {provider}", _pc(pc + 4)])
    if funct3 == 0:
        return f"addi x{rd}, x{rs1}, {imm}", _add_sub(pc, rd, rs1, imm=imm)
    if funct3 in names:
        name = names[funct3]
        setup = [load_rs1, f"data modify storage computer:cpu imm set value {imm}"]
        return f"{name} x{rd}, x{rs1}, {imm}", _call(name, pc + 4, rd, setup)
    if funct3 == 1:
        name = "slli"
    else:  # funct3 == 5
        name = "srai" if funct7 >= 32 else "srli"
    asm = f"{name} x{rd}, x{rs1}, {shamt}"
    if rd == 0:
        return asm, [_pc(pc + 4)]
    if shamt == 0:
        return asm, [_xload(f"x{rd}", rs1), _pc(pc + 4)]
    provider = _json(_SHIFT_PROVIDERS[name]({"type": "minecraft:storage", "storage": "computer:cpu", "path": f"x{rs1}"}, shamt))
    return asm, [f"data modify storage computer:cpu x{rd} set compute default integer {provider}", _pc(pc + 4)]


def _json(obj):
    return json.dumps(obj, separators=(",", ":"))


def _p_add(*inputs):
    return {"type": "minecraft:add", "inputs": list(inputs)}


def _p_mul(*inputs):
    return {"type": "minecraft:mul", "inputs": list(inputs)}


def _p_mod(left, right):
    return {"type": "minecraft:floor_mod", "left": left, "right": right}


def _p_div2k(x, k):
    if k <= 30:
        return {"type": "minecraft:floor_div", "left": x, "right": 1 << k}
    return {"type": "minecraft:floor_div", "left": _p_div2k(x, 30), "right": 2}


def _p_srai(x, k):
    return _p_div2k(x, k)


def _p_srli(x, k):
    if k >= 2:
        return _p_mod(_p_div2k(x, k), 1 << (32 - k))
    return _p_add(_p_mod(_p_div2k(x, 1), 1 << 30), _p_mul(_p_div2k(x, 31), -(1 << 30)))


def _p_slli(x, k):
    if k == 31:
        return _p_mul(_p_mod(x, 2), -(1 << 31))
    m = 31 - k
    return _p_add(_p_mul(_p_mod(x, 1 << m), 1 << k), _p_mul(_p_mod(_p_div2k(x, m), 2), -(1 << 31)))


_SHIFT_PROVIDERS = {"slli": _p_slli, "srli": _p_srli, "srai": _p_srai}


def _lui(pc, word):
    rd = (word >> 7) & 0x1F
    imm = s32(word & 0xFFFFF000)
    lines = [] if rd == 0 else [f"data modify storage computer:cpu x{rd} set value {imm}"]
    return f"lui x{rd}, {imm}", lines + [_pc(pc + 4)]


def _op_fp(pc, word):
    """Same decision tree as cpu/execute/op_fp_dispatch; None where it errors/is undefined."""
    rd = (word >> 7) & 0x1F
    funct3 = (word >> 12) & 0x7
    rs1 = (word >> 15) & 0x1F
    rs2 = (word >> 20) & 0x1F
    funct7 = (word >> 25) & 0x7F
    f1, f2, x1 = _fload("rs1_val", rs1), _fload("rs2_val", rs2), _xload("rs1_val", rs1)
    if funct7 in (0x00, 0x04, 0x08, 0x0C):
        name = {0x00: "fadd.s", 0x04: "fsub.s", 0x08: "fmul.s", 0x0C: "fdiv.s"}[funct7]
        return f"{name} f{rd}, f{rs1}, f{rs2}", _float_op(name, pc, rd, rs1, rs2)
    elif funct7 == 0x10 and funct3 in (0, 1, 2):
        name, setup, dest, args = ("fsgnj.s", "fsgnjn.s", "fsgnjx.s")[funct3], [f1, f2], "f", f"f{rs1}, f{rs2}"
    elif funct7 == 0x14 and funct3 in (0, 1):
        name, setup, dest, args = ("fmin.s", "fmax.s")[funct3], [f1, f2], "f", f"f{rs1}, f{rs2}"
    elif funct7 == 0x50 and funct3 in (0, 1, 2):
        name, setup, dest, args = ("fle.s", "flt.s", "feq.s")[funct3], [f1, f2], "x", f"f{rs1}, f{rs2}"
    elif funct7 == 0x60:
        name, setup, dest, args = ("fcvt.w.s" if rs2 == 0 else "fcvt.wu.s"), [f1], "x", f"f{rs1}"
    elif funct7 == 0x68:
        name, setup, dest, args = ("fcvt.s.w" if rs2 == 0 else "fcvt.s.wu"), [x1], "f", f"x{rs1}"
    elif funct7 == 0x70 and funct3 in (0, 1):
        name, setup, dest, args = ("fmv.x.w", "fclass.s")[funct3], [f1], "x", f"f{rs1}"
    elif funct7 == 0x78:
        name, setup, dest, args = "fmv.w.x", [x1], "f", f"x{rs1}"
    else:
        return None
    return f"{name} {dest}{rd}, {args}", _call(name, pc + 4, rd, setup, dest)


def _fields(word):
    return dict(rd=(word >> 7) & 0x1F, funct3=(word >> 12) & 0x7, rs1=(word >> 15) & 0x1F,
                rs2=(word >> 20) & 0x1F, rs3=(word >> 27) & 0x1F, funct7=(word >> 25) & 0x7F,
                imm_i=_sext(word >> 20, 12),
                imm_s=_sext(((word >> 25) << 5) | ((word >> 7) & 0x1F), 12),
                imm_b=_sext((((word >> 31) & 1) << 12) | (((word >> 7) & 1) << 11)
                            | (((word >> 25) & 0x3F) << 5) | (((word >> 8) & 0xF) << 1), 13),
                imm_j=_sext((((word >> 31) & 1) << 20) | (((word >> 12) & 0xFF) << 12)
                            | (((word >> 20) & 1) << 11) | (((word >> 21) & 0x3FF) << 1), 21))


def _auipc(pc, word):
    f = _fields(word)
    imm = s32(word & 0xFFFFF000)
    rd = f["rd"]
    lines = [] if rd == 0 else [f"data modify storage computer:cpu x{rd} set value {s32(pc + imm)}"]
    return f"auipc x{rd}, {imm}", lines + [_pc(pc + 4)]


def _jal(pc, word):
    f = _fields(word)
    rd, target = f["rd"], pc + f["imm_j"]
    lines = [] if rd == 0 else [f"data modify storage computer:cpu x{rd} set value {s32(pc + 4)}"]
    return f"jal x{rd}, {f['imm_j']}", lines + [_pc(target)]


def _jalr(pc, word):
    """Same as cpu/execute/jalr, including the halt on `jalr x0, 0` to address 0."""
    f = _fields(word)
    rd, rs1, imm = f["rd"], f["rs1"], f["imm_i"]
    lines = [_xload("rs1_val", rs1), f"data modify storage computer:cpu imm set value {imm}",
             "function computer:instruction/jalr"]
    if may_error("jalr"):
        lines.append(GUARD)
    if rd != 0:
        lines.append(f"data modify storage computer:cpu x{rd} set value {s32(pc + 4)}")
    lines.append("data modify storage computer:cpu pc set from storage computer:alu result")
    if rd == 0:
        lines.append("execute if data storage computer:alu {result: 0} run scoreboard players set done stats 1")
    return f"jalr x{rd}, {imm}(x{rs1})", lines


_SIGNED_BRANCH = {0: ("beq", "if", "="), 1: ("bne", "unless", "="), 4: ("blt", "if", "<"), 5: ("bge", "unless", "<")}
_SIGNED_BRANCH_ZERO = {"=": "matches 0", "<": "matches ..-1"}


def _branch(pc, word):
    f = _fields(word)
    rs1, rs2, funct3 = f["rs1"], f["rs2"], f["funct3"]
    taken, not_taken = pc + f["imm_b"], pc + 4
    if funct3 in _SIGNED_BRANCH:
        # signed compare done inline on scores (same logic as instruction/beq, bne, blt, bge)
        name, cond, op = _SIGNED_BRANCH[funct3]
        lines = [f"execute store result score _rs1 alu run data get storage computer:cpu x{rs1}"]
        if rs2 == 0:
            test = f"score _rs1 alu {_SIGNED_BRANCH_ZERO[op]}"
        else:
            lines.append(f"execute store result score _rs2 alu run data get storage computer:cpu x{rs2}")
            test = f"score _rs1 alu {op} _rs2 alu"
        lines += [_pc(not_taken), f"execute {cond} {test} run {_pc(taken)}"]
    elif funct3 in (6, 7):
        name = "bltu" if funct3 == 6 else "bgeu"
        lines = [_xload("rs1_val", rs1), _xload("rs2_val", rs2), f"function computer:instruction/{name}"]
        if may_error(name):
            lines.append(GUARD)
        lines += [_pc(not_taken), f"execute unless data storage computer:alu {{result: 0}} run {_pc(taken)}"]
    else:
        return None
    return f"{name} x{rs1}, x{rs2}, {f['imm_b']}", lines


def _op(pc, word):
    """Same decision tree as cpu/execute/op_dispatch (every funct3 is defined)."""
    f = _fields(word)
    funct3, funct7 = f["funct3"], f["funct7"]
    if funct7 == 0x01:
        name = ("mul", "mulh", "mulhsu", "mulhu", "div", "divu", "rem", "remu")[funct3]
    else:
        name = {0: "sub" if funct7 == 32 else "add", 1: "sll", 2: "slt", 3: "sltu", 4: "xor",
                5: "sra" if funct7 == 32 else "srl", 6: "or", 7: "and"}[funct3]
    asm = f"{name} x{f['rd']}, x{f['rs1']}, x{f['rs2']}"
    if name in ("add", "sub"):
        return asm, _add_sub(pc, f["rd"], f["rs1"], rs2=f["rs2"], sub=name == "sub")
    setup = [_xload("rs1_val", f["rs1"]), _xload("rs2_val", f["rs2"])]
    if name in ("and", "or", "xor"):
        if f["rd"] == 0:
            return asm, [_pc(pc + 4)]
        return asm, setup + [f"data modify storage computer:cpu x{f['rd']} set compute default integer computer:alu/{name}_regs",
                             _pc(pc + 4)]
    return asm, _call(name, pc + 4, f["rd"], setup)


def _mem_addr(rs1, imm):
    """Lines computing computer:cpu _mem_addr = x[rs1] + imm (as cpu/execute/load and store).

    The number provider fails only on int32 overflow: then memory/__internal/addr_overflow wraps it."""
    if imm == 0:
        return [f"data modify storage computer:cpu _mem_addr set from storage computer:cpu x{rs1}"]
    if rs1 == 0:
        return [f"data modify storage computer:cpu _mem_addr set value {imm}"]
    add = {"type": "minecraft:add", "inputs": [_xnode(rs1), imm]}
    return [f"execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run {_compute(add)}",
            f'execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {{a:"x{rs1}",imm:{imm}}}']


# Memory accesses: instruction/fast/<name> reads or writes the RAM cell directly (words: when the address is
# aligned and outside the MMIO area; stores: outside the code), and falls back to instruction/<name> otherwise.
FAST_MEMORY = {name: f"fast/{name}" for name in ("lw", "sw", "fsw", "lb", "lbu", "lh", "lhu", "sb", "sh")}


def _load(pc, word):
    f = _fields(word)
    names = {0: "lb", 1: "lh", 2: "lw", 4: "lbu", 5: "lhu"}
    if f["funct3"] not in names:
        return None
    name = names[f["funct3"]]
    setup = _mem_addr(f["rs1"], f["imm_i"])
    return (f"{name} x{f['rd']}, {f['imm_i']}(x{f['rs1']})",
            _call(FAST_MEMORY.get(name, name), pc + 4, f["rd"], setup, side_effects=True))


def _store(pc, word):
    f = _fields(word)
    names = {0: "sb", 1: "sh", 2: "sw"}
    if f["funct3"] not in names:
        return None
    name = names[f["funct3"]]
    setup = _mem_addr(f["rs1"], f["imm_s"]) + [_xload("rs2_val", f["rs2"])]
    return (f"{name} x{f['rs2']}, {f['imm_s']}(x{f['rs1']})",
            _call(FAST_MEMORY.get(name, name), pc + 4, 0, setup, dest=None))


def _load_fp(pc, word):
    """Same as cpu/execute/load_fp: funct3 is not checked, always flw.

    Reads the float_value of computer:ram_<addr> in place. A cell without float_value (int bits written by
    sw, unaligned address: no such cell, peripherals) goes to instruction/fast/flw_slow, which runs
    instruction/flw and leaves the block, so no error guard is needed on the fast path."""
    f = _fields(word)
    rd = f["rd"]
    slow = (f'function computer:instruction/fast/flw_slow '
            f'{{pc:{s32(pc)},next:{s32(pc + 4)},rd:"f{rd}",rest:{REST}}}')
    lines = _mem_addr(f["rs1"], f["imm_i"]) + [
        'data modify storage computer:alu result set value "none"',
        "function computer:memory/__internal/fast_read_word_float with storage computer:cpu",
        f'execute if data storage computer:alu {{result:"none"}} run return run {slow}',
        "scoreboard players add read stats 1",
        "scoreboard players add flw_cache_hit stats 1",
        f"data modify storage computer:cpu f{rd} set from storage computer:alu result",
        _pc(pc + 4)]
    return f"flw f{rd}, {f['imm_i']}(x{f['rs1']})", lines


def _store_fp(pc, word):
    """Same as cpu/execute/store_fp: funct3 is not checked, always fsw."""
    f = _fields(word)
    setup = _mem_addr(f["rs1"], f["imm_s"]) + [_fload("rs2_val", f["rs2"])]
    return f"fsw f{f['rs2']}, {f['imm_s']}(x{f['rs1']})", _call(FAST_MEMORY["fsw"], pc + 4, 0, setup, dest=None)


def _fma(name):
    def emit_fma(pc, word):
        f = _fields(word)
        return (f"{name} f{f['rd']}, f{f['rs1']}, f{f['rs2']}, f{f['rs3']}",
                _float_op(name, pc, f["rd"], f["rs1"], f["rs2"], f["rs3"]))
    return emit_fma


# SYSTEM (0x73) is not emitted: cpu/execute/system only raises "not yet implemented".
# opcode -> emitter(pc, word) -> (asm comment, lines), or None to leave the PC to the slow path
EMITTERS = {
    0x03: _load,
    0x07: _load_fp,
    0x13: _op_imm,
    0x17: _auipc,
    0x23: _store,
    0x27: _store_fp,
    0x33: _op,
    0x37: _lui,
    0x43: _fma("fmadd"),
    0x47: _fma("fmsub"),
    0x4B: _fma("fnmsub"),
    0x4F: _fma("fnmadd"),
    0x53: _op_fp,
    0x63: _branch,
    0x67: _jalr,
    0x6F: _jal,
}


def emit_lines(pc, word):
    """(asm comment, lines) of the instruction at pc, or None to leave it to the slow path."""
    emitter = EMITTERS.get(word & 0x7F)
    if emitter is None:
        return None
    return emitter(pc, word)


def emit(pc, word):
    emitted = emit_lines(pc, word)
    if emitted is None:
        return None
    asm, lines = emitted
    return f"# {asm}\n" + "\n".join(lines).replace(REST, "0") + "\nreturn 1\n"


# Basic blocks: blk_<pc> runs every instruction from pc to the next jump in one call of cycle/do_block.
CONTROL_OPCODES = (0x63, 0x67, 0x6F)  # branches, jalr, jal: they end a block
STORE_OPCODES = (0x23, 0x27)           # sw/sh/sb, fsw: may ask for stdin or overwrite the code
MAX_BLOCK = 32


def _jump_target(pc, word):
    opcode = word & 0x7F
    if opcode == 0x63:
        return pc + _fields(word)["imm_b"]
    if opcode == 0x6F:
        return pc + _fields(word)["imm_j"]
    return None


def split_blocks(emitted):
    """Basic blocks of at least 2 instructions, as lists of pc, from {pc: (word, asm, lines)}."""
    leaders = set()
    for pc, (word, _, _) in emitted.items():
        if (word & 0x7F) in CONTROL_OPCODES:
            leaders.add(pc + 4)
            target = _jump_target(pc, word)
            if target is not None:
                leaders.add(target)
    blocks, block = [], []
    for pc in sorted(emitted):
        if block and (pc in leaders or pc != block[-1] + 4 or len(block) == MAX_BLOCK):
            blocks.append(block)
            block = []
        block.append(pc)
        if (emitted[pc][0] & 0x7F) in CONTROL_OPCODES:
            blocks.append(block)
            block = []
    if block:
        blocks.append(block)
    return [b for b in blocks if len(b) >= 2]


def _block_exit(pc_next, rest):
    return f"return run function computer:cycle/__internal/block_exit {{pc:{s32(pc_next)},rest:{rest}}}"


def emit_block(block, emitted):
    """Text of blk_<block[0]>: the instructions of the block, pc and counters updated once."""
    n = len(block)
    out = [f"# {n} instructions, from pc {s32(block[0])} to {s32(block[-1])}",
           f"execute unless score _n_cycles Time matches {n}.. run return fail",
           f"scoreboard players remove _n_cycles Time {n}",
           f"scoreboard players add cycle stats {n}",
           f"scoreboard players add pc_predecoded_hit alu {n}"]
    for i, pc in enumerate(block):
        word, asm, lines = emitted[pc]
        last = i == n - 1
        if not last:
            assert lines and lines[-1] == _pc(pc + 4), f"pc {pc}: {asm} does not end with pc = pc + 4"
            lines = lines[:-1]
        out.append(f"# {asm}")
        if i > 0 and GUARD in lines:
            out.append(_pc(pc))  # an error stops at this instruction, as with pc_<pc>
        out += [line.replace(REST, str(n - 1 - i)) for line in lines]
        if not last and (word & 0x7F) in STORE_OPCODES:
            out.append(f"execute if data storage computer:ram_268305920 {{value:1}} run {_block_exit(pc + 4, n - 1 - i)}")
            out.append(f"execute if score predecoded alu matches 0 run {_block_exit(pc + 4, n - 1 - i)}")
    out.append("return 1")
    return "\n".join(out) + "\n"


def write_predecoded(prog_id, words):
    """Write pc_<pc> for every instruction and blk_<pc> for every basic block.

    Returns (instructions written, words, blocks written)."""
    out_dir = os.path.join(PREDECODED_DIR, *prog_id.split("/"))
    if os.path.isdir(out_dir):
        shutil.rmtree(out_dir)
    os.makedirs(out_dir)
    emitted = {}
    total = 0
    for pc, word in words:
        total += 1
        lines = emit_lines(pc, word)
        if lines is None:
            continue
        emitted[pc] = (word,) + tuple(lines)
        with open(os.path.join(out_dir, f"pc_{s32(pc)}.mcfunction"), "w", encoding="utf-8") as f:
            f.write(emit(pc, word))
    blocks = split_blocks(emitted)
    for block in blocks:
        with open(os.path.join(out_dir, f"blk_{s32(block[0])}.mcfunction"), "w", encoding="utf-8") as f:
            f.write(emit_block(block, emitted))
    return len(emitted), total, len(blocks)


def clear_predecoded(prog_id):
    out_dir = os.path.join(PREDECODED_DIR, *prog_id.split("/"))
    if os.path.isdir(out_dir):
        shutil.rmtree(out_dir)


def enable_commands(prog_id, code_start, code_end):
    return [
        f'data modify storage computer:cpu predecoded_prog set value "{prog_id}"',
        f"scoreboard players set code_start alu {s32(code_start)}",
        f"scoreboard players set code_end alu {s32(code_end)}",
        "scoreboard players set predecoded alu 1",
    ]


def words_from_bytes(program_bytes, start=0, end=None):
    end = len(program_bytes) if end is None else min(end, len(program_bytes))
    for addr in range(start - start % 4, end, 4):
        word = 0
        for i in range(4):
            if addr + i < len(program_bytes):
                word |= program_bytes[addr + i] << (i * 8)
        yield addr, word


def elf_section(path, name):
    with open(path, "rb") as f:
        data = f.read()
    if data[:4] != b"\x7fELF" or data[4] != 1 or data[5] != 1:
        raise ValueError(f"{path}: not an ELF32 little-endian file")
    e_shoff, = struct.unpack_from("<I", data, 0x20)
    e_shentsize, e_shnum, e_shstrndx = struct.unpack_from("<HHH", data, 0x2E)

    def sh(i):
        return struct.unpack_from("<IIIIIIIIII", data, e_shoff + i * e_shentsize)

    strtab_off = sh(e_shstrndx)[4]
    for i in range(e_shnum):
        sh_name, _, _, sh_addr, _, sh_size = sh(i)[:6]
        end = data.index(b"\0", strtab_off + sh_name)
        if data[strtab_off + sh_name:end].decode() == name:
            return sh_addr, sh_size
    return None
