import math
import os
import struct

import predecode


def hex_to_signed32(val):
    """Convert unsigned 32-bit int to signed 32-bit int (for Minecraft storage)."""
    return struct.unpack('>i', struct.pack('>I', val & 0xFFFFFFFF))[0]


def parse_hexdump(lines):
    """Parse hexdump lines into a flat list of byte values."""
    hex_lines = ["".join(line.strip().split("|")[0].split(" ")[1:]) for line in lines]
    program = "".join(hex_lines)
    if len(program) % 2 != 0:
        raise Exception("Invalid length of hex data")
    return [int(program[i:i+2], 16) for i in range(0, len(program), 2)]


with open(os.path.join("programs", "output_dump.txt"), 'r') as f:
    lines = f.readlines()

program_bytes = parse_hexdump(lines)

FUNC_DIR = os.path.join("Computer", "data", "computer", "function")
MAX_CYCLE = 500000

# Opt-out of the per-word float precompute to shrink program_load.mcfunction
# by 2 when the program does not use floats. Set SKIP_FLOAT_PRECOMPUTE=1
# in the environment to enable.
skip_float = os.environ.get("SKIP_FLOAT_PRECOMPUTE", "").lower() in ("1", "true", "yes", "on")
if skip_float:
    print("SKIP_FLOAT_PRECOMPUTE=1: omitting float_value precompute")

# Pre-decoded instructions. Set NO_PREDECODE=1 to disable it.
PREDECODED_PROG = "main"
ELF_PATH = os.path.join("programs", "main.elf")
use_predecode = os.environ.get("NO_PREDECODE", "").lower() not in ("1", "true", "yes", "on")
if use_predecode:
    text = predecode.elf_section(ELF_PATH, ".text")
    if text is None:
        raise Exception(f"No .text section in {ELF_PATH}")
    text_addr, text_size = text
    written, total = predecode.write_predecoded(
        PREDECODED_PROG, predecode.words_from_bytes(program_bytes, text_addr, text_addr + text_size))
    print(f"predecode: {written}/{total} instructions of .text pre-decoded into computer:predecoded/{PREDECODED_PROG}/")
else:
    predecode.clear_predecoded(PREDECODED_PROG)
    print("NO_PREDECODE=1: predecoded code disabled")

# Generate program_load.mcfunction using storage-based RAM
with open(os.path.join(FUNC_DIR, "program_load.mcfunction"), 'w') as f:
    for addr in range(0, len(program_bytes), 4):
        word = 0
        for i in range(4):
            if addr + i < len(program_bytes):
                word |= program_bytes[addr + i] << (i * 8)
        if word == 0:
            continue  # skip zero words (uninitialized memory)
        signed_word = hex_to_signed32(word)
        f.write(f"data modify storage computer:ram_{addr} value set value {signed_word}\n")
        if not skip_float:
            float_val = struct.unpack('<f', struct.pack('<I', word))[0]
            if math.isfinite(float_val):
                f.write(f"data modify storage computer:ram_{addr} float_value set value {float_val}f\n")
    f.write(f"function computer:reset\n")
    if use_predecode:
        for cmd in predecode.enable_commands(PREDECODED_PROG, text_addr, text_addr + text_size):
            f.write(cmd + "\n")

with open(os.path.join(FUNC_DIR, "program_run_until_end.mcfunction"), 'w') as f:
    f.write(f"execute unless score error stats matches 1 run execute unless score done stats matches 1 run execute if score cycle stats matches ..{MAX_CYCLE} run function computer:cycle/do_cycle\n")
    f.write(f"execute unless score error stats matches 1 run execute unless score done stats matches 1 run execute if score cycle stats matches ..{MAX_CYCLE} run function computer:program_run_until_end\n")

with open(os.path.join(FUNC_DIR, "program_run.mcfunction"), 'w') as f:
    f.write(f"# load\n")
    f.write(f"function computer:program_load\n\n")
    f.write(f"# run\n")
    f.write(f"function computer:program_run_until_end\n\n")
    f.write(f"# end\n")
    f.write('execute if score error stats matches 1 run function computer:debug/print_error {"message": \'{"text":"Program has been stopped","color":"red"}\'}\n')
    f.write('execute if score done stats matches 1 run function computer:debug/print_log {"message": \'{"text":"Program has been completed","bold":true,"color":"green"}\'}\n')

print("Done")
