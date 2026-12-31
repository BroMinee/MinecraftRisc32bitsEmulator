# 28 instructions, from pc 128 to 236
execute unless score _n_cycles Time matches 28.. run return fail
scoreboard players remove _n_cycles Time 28
scoreboard players add cycle stats 28
scoreboard players add pc_predecoded_hit alu 28
# fmv.w.x f1, x2
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fdiv.s f26, f0, f1
data modify storage computer:cpu pc set value 132
data modify storage computer:cpu rs1_val set from storage computer:cpu f0
data modify storage computer:cpu rs2_val set from storage computer:cpu f1
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f26 set from storage computer:alu result
# lui x1, 1073741824
data modify storage computer:cpu x1 set value 1073741824
# addi x1, x1, -1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},-1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:-1}
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 144
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 1073741824
data modify storage computer:cpu x2 set value 1073741824
# addi x2, x2, -1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},-1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:-1}
data modify storage computer:cpu x2 set from storage computer:alu result
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 156
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fdiv.s f25, f0, f1
data modify storage computer:cpu pc set value 160
data modify storage computer:cpu rs1_val set from storage computer:cpu f0
data modify storage computer:cpu rs2_val set from storage computer:cpu f1
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f25 set from storage computer:alu result
# lui x1, 1199570944
data modify storage computer:cpu x1 set value 1199570944
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 168
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 998244352
data modify storage computer:cpu x2 set value 998244352
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 176
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fdiv.s f23, f0, f1
data modify storage computer:cpu pc set value 180
data modify storage computer:cpu rs1_val set from storage computer:cpu f0
data modify storage computer:cpu rs2_val set from storage computer:cpu f1
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f23 set from storage computer:alu result
# lui x1, -8388608
data modify storage computer:cpu x1 set value -8388608
# addi x1, x1, -1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},-1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:-1}
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 192
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, -8388608
data modify storage computer:cpu x2 set value -8388608
# addi x2, x2, -1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},-1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:-1}
data modify storage computer:cpu x2 set from storage computer:alu result
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 204
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fdiv.s f22, f0, f1
data modify storage computer:cpu pc set value 208
data modify storage computer:cpu rs1_val set from storage computer:cpu f0
data modify storage computer:cpu rs2_val set from storage computer:cpu f1
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f22 set from storage computer:alu result
# lui x1, 1621983232
data modify storage computer:cpu x1 set value 1621983232
# addi x1, x1, -1812
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},-1812]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:-1812}
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 220
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 1594540032
data modify storage computer:cpu x2 set value 1594540032
# addi x2, x2, 1827
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},1827]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:1827}
data modify storage computer:cpu x2 set from storage computer:alu result
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 232
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fdiv.s f21, f0, f1
data modify storage computer:cpu pc set value 236
data modify storage computer:cpu rs1_val set from storage computer:cpu f0
data modify storage computer:cpu rs2_val set from storage computer:cpu f1
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f21 set from storage computer:alu result
data modify storage computer:cpu pc set value 240
return 1
