# 32 instructions, from pc 4896 to 5020
execute unless score _n_cycles Time matches 32.. run return fail
scoreboard players remove _n_cycles Time 32
scoreboard players add cycle stats 32
scoreboard players add pc_predecoded_hit alu 32
# fadd.s f14, f14, f15
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f14",b:"f15",c:"f15",rd:"f14"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# flw f29, 136(x15)
data modify storage computer:cpu pc set value 4900
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},136]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:136}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f29 set from storage computer:alu result
# lui x15, 12288
data modify storage computer:cpu x15 set value 12288
# flw f21, 192(x15)
data modify storage computer:cpu pc set value 4908
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},192]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:192}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f21 set from storage computer:alu result
# lui x15, 12288
data modify storage computer:cpu x15 set value 12288
# fcvt.w.s x13, f14
data modify storage computer:cpu pc set value 4916
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
function computer:instruction/fcvt.w.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
# flw f20, 196(x15)
data modify storage computer:cpu pc set value 4920
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},196]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:196}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f20 set from storage computer:alu result
# lui x15, 12288
data modify storage computer:cpu x15 set value 12288
# fcvt.s.w f14, x13
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f14 set from storage computer:alu result
# flw f19, 200(x15)
data modify storage computer:cpu pc set value 4932
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},200]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:200}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f19 set from storage computer:alu result
# lui x15, 12288
data modify storage computer:cpu x15 set value 12288
# fnmsub f14, f14, f16, f13
data modify storage computer:cpu pc set value 4940
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:negate","input":{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f16"}]}},{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fnmsub",a:"f14",b:"f16",c:"f13",rd:"f14"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# flw f18, 204(x15)
data modify storage computer:cpu pc set value 4944
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},204]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:204}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f18 set from storage computer:alu result
# addi x16, x13, 127
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},127]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x13",imm:127}
data modify storage computer:cpu x16 set from storage computer:alu result
# slli x16, x16, 23
data modify storage computer:cpu x16 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x16"},"right":256},8388608]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x16"},"right":256},"right":2},-2147483648]}]}
# addi x15, x0, -126
data modify storage computer:cpu x15 set value -126
# fdiv.s f8, f14, f7
data modify storage computer:cpu pc set value 4960
data modify storage computer:cpu f8 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f7"}}
execute if data storage computer:cpu {f8:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f14",b:"f7",c:"f7",rd:"f8"}
execute if score error stats matches 1.. run return 1
# fmul.s f30, f14, f29
data modify storage computer:cpu pc set value 4964
data modify storage computer:cpu f30 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f29"}]}
execute if data storage computer:cpu {f30:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f14",b:"f29",c:"f29",rd:"f30"}
execute if score error stats matches 1.. run return 1
# fadd.s f15, f14, f1
data modify storage computer:cpu pc set value 4968
data modify storage computer:cpu f15 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]}
execute if data storage computer:cpu {f15:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f14",b:"f1",c:"f1",rd:"f15"}
execute if score error stats matches 1.. run return 1
# fmul.s f28, f14, f6
data modify storage computer:cpu pc set value 4972
data modify storage computer:cpu f28 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f6"}]}
execute if data storage computer:cpu {f28:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f14",b:"f6",c:"f6",rd:"f28"}
execute if score error stats matches 1.. run return 1
# fmul.s f31, f14, f2
data modify storage computer:cpu pc set value 4976
data modify storage computer:cpu f31 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f2"}]}
execute if data storage computer:cpu {f31:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f14",b:"f2",c:"f2",rd:"f31"}
execute if score error stats matches 1.. run return 1
# sw x16, 12(x2)
data modify storage computer:cpu pc set value 4980
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},12]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:12}
data modify storage computer:cpu rs2_val set from storage computer:cpu x16
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:4984,rest:10}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:4984,rest:10}
# fmul.s f30, f30, f14
data modify storage computer:cpu pc set value 4984
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f30"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f30",b:"f14",c:"f14",rd:"f30"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f30 set from storage computer:alu result
# fdiv.s f13, f14, f5
data modify storage computer:cpu pc set value 4988
data modify storage computer:cpu f13 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f5"}}
execute if data storage computer:cpu {f13:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f14",b:"f5",c:"f5",rd:"f13"}
execute if score error stats matches 1.. run return 1
# fadd.s f15, f15, f30
data modify storage computer:cpu pc set value 4992
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f30"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f15",b:"f30",c:"f30",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fdiv.s f9, f14, f4
data modify storage computer:cpu pc set value 4996
data modify storage computer:cpu f9 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f4"}}
execute if data storage computer:cpu {f9:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f14",b:"f4",c:"f4",rd:"f9"}
execute if score error stats matches 1.. run return 1
# fmul.s f30, f8, f30
data modify storage computer:cpu pc set value 5000
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f8"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f30"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f8",b:"f30",c:"f30",rd:"f30"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f30 set from storage computer:alu result
# fdiv.s f8, f14, f3
data modify storage computer:cpu pc set value 5004
data modify storage computer:cpu f8 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f3"}}
execute if data storage computer:cpu {f8:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f14",b:"f3",c:"f3",rd:"f8"}
execute if score error stats matches 1.. run return 1
# fmul.s f28, f28, f30
data modify storage computer:cpu pc set value 5008
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f28"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f30"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f28",b:"f30",c:"f30",rd:"f28"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f28 set from storage computer:alu result
# fadd.s f15, f15, f30
data modify storage computer:cpu pc set value 5012
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f30"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f15",b:"f30",c:"f30",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fdiv.s f30, f14, f21
data modify storage computer:cpu pc set value 5016
data modify storage computer:cpu f30 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f21"}}
execute if data storage computer:cpu {f30:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f14",b:"f21",c:"f21",rd:"f30"}
execute if score error stats matches 1.. run return 1
# fmul.s f13, f13, f28
data modify storage computer:cpu pc set value 5020
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f28"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f13",b:"f28",c:"f28",rd:"f13"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
data modify storage computer:cpu pc set value 5024
return 1
