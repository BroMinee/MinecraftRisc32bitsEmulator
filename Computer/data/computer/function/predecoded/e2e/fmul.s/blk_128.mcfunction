# 32 instructions, from pc 128 to 252
execute unless score _n_cycles Time matches 32.. run return fail
scoreboard players remove _n_cycles Time 32
scoreboard players add cycle stats 32
scoreboard players add pc_predecoded_hit alu 32
# addi x2, x0, 0
data modify storage computer:cpu x2 set value 0
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 132
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fmul.s f25, f0, f1
data modify storage computer:cpu pc set value 136
data modify storage computer:cpu f25 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]}
execute if data storage computer:cpu {f25:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f0",b:"f1",c:"f1",rd:"f25"}
execute if score error stats matches 1.. run return 1
# addi x1, x0, 0
data modify storage computer:cpu x1 set value 0
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 144
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# addi x2, x0, 0
data modify storage computer:cpu x2 set value 0
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 152
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fmul.s f21, f0, f1
data modify storage computer:cpu pc set value 156
data modify storage computer:cpu f21 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]}
execute if data storage computer:cpu {f21:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f0",b:"f1",c:"f1",rd:"f21"}
execute if score error stats matches 1.. run return 1
# lui x1, 1056964608
data modify storage computer:cpu x1 set value 1056964608
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 164
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 1056964608
data modify storage computer:cpu x2 set value 1056964608
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 172
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fmul.s f12, f0, f1
data modify storage computer:cpu pc set value 176
data modify storage computer:cpu f12 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]}
execute if data storage computer:cpu {f12:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f0",b:"f1",c:"f1",rd:"f12"}
execute if score error stats matches 1.. run return 1
# lui x1, 1036832768
data modify storage computer:cpu x1 set value 1036832768
# addi x1, x1, -819
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},-819]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:-819}
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 188
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 1045221376
data modify storage computer:cpu x2 set value 1045221376
# addi x2, x2, -819
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},-819]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:-819}
data modify storage computer:cpu x2 set from storage computer:alu result
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 200
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fmul.s f11, f0, f1
data modify storage computer:cpu pc set value 204
data modify storage computer:cpu f11 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]}
execute if data storage computer:cpu {f11:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f0",b:"f1",c:"f1",rd:"f11"}
execute if score error stats matches 1.. run return 1
# lui x1, 1078521856
data modify storage computer:cpu x1 set value 1078521856
# addi x1, x1, 1475
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},1475]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:1475}
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 216
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 1076719616
data modify storage computer:cpu x2 set value 1076719616
# addi x2, x2, 164
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},164]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:164}
data modify storage computer:cpu x2 set from storage computer:alu result
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 228
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fmul.s f10, f0, f1
data modify storage computer:cpu pc set value 232
data modify storage computer:cpu f10 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]}
execute if data storage computer:cpu {f10:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f0",b:"f1",c:"f1",rd:"f10"}
execute if score error stats matches 1.. run return 1
# lui x1, 2123788288
data modify storage computer:cpu x1 set value 2123788288
# addi x1, x1, 1689
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},1689]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:1689}
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 244
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 1056964608
data modify storage computer:cpu x2 set value 1056964608
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 252
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
data modify storage computer:cpu pc set value 256
return 1
