# 32 instructions, from pc 0 to 124
execute unless score _n_cycles Time matches 32.. run return fail
scoreboard players remove _n_cycles Time 32
scoreboard players add cycle stats 32
scoreboard players add pc_predecoded_hit alu 32
# lui x1, 8388608
data modify storage computer:cpu x1 set value 8388608
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 2139095040
data modify storage computer:cpu x2 set value 2139095040
# addi x2, x2, -1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},-1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:-1}
data modify storage computer:cpu x2 set from storage computer:alu result
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 16
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fdiv.s f31, f0, f1
data modify storage computer:cpu pc set value 20
data modify storage computer:cpu f31 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}}
execute if data storage computer:cpu {f31:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f0",b:"f1",c:"f1",rd:"f31"}
execute if score error stats matches 1.. run return 1
# lui x1, 1078530048
data modify storage computer:cpu x1 set value 1078530048
# addi x1, x1, -37
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},-37]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:-37}
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 32
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 1076756480
data modify storage computer:cpu x2 set value 1076756480
# addi x2, x2, -1964
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},-1964]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:-1964}
data modify storage computer:cpu x2 set from storage computer:alu result
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 44
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fdiv.s f29, f0, f1
data modify storage computer:cpu pc set value 48
data modify storage computer:cpu f29 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}}
execute if data storage computer:cpu {f29:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f0",b:"f1",c:"f1",rd:"f29"}
execute if score error stats matches 1.. run return 1
# lui x1, 1900670976
data modify storage computer:cpu x1 set value 1900670976
# addi x1, x1, 714
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},714]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:714}
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 60
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 841732096
data modify storage computer:cpu x2 set value 841732096
# addi x2, x2, -905
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},-905]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:-905}
data modify storage computer:cpu x2 set from storage computer:alu result
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 72
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fdiv.s f28, f0, f1
data modify storage computer:cpu pc set value 76
data modify storage computer:cpu f28 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}}
execute if data storage computer:cpu {f28:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f0",b:"f1",c:"f1",rd:"f28"}
execute if score error stats matches 1.. run return 1
# lui x1, 241905664
data modify storage computer:cpu x1 set value 241905664
# addi x1, x1, -1706
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},-1706]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:-1706}
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 88
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 1287569408
data modify storage computer:cpu x2 set value 1287569408
# addi x2, x2, -992
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},-992]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:-992}
data modify storage computer:cpu x2 set from storage computer:alu result
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 100
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fdiv.s f27, f0, f1
data modify storage computer:cpu pc set value 104
data modify storage computer:cpu f27 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}}
execute if data storage computer:cpu {f27:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f0",b:"f1",c:"f1",rd:"f27"}
execute if score error stats matches 1.. run return 1
# lui x1, -940498944
data modify storage computer:cpu x1 set value -940498944
# addi x1, x1, 101
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},101]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:101}
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 116
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 1145389056
data modify storage computer:cpu x2 set value 1145389056
# addi x2, x2, 397
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},397]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:397}
data modify storage computer:cpu x2 set from storage computer:alu result
data modify storage computer:cpu pc set value 128
return 1
