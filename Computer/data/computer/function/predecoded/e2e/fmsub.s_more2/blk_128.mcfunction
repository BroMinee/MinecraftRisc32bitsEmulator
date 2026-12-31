# 26 instructions, from pc 128 to 228
execute unless score _n_cycles Time matches 26.. run return fail
scoreboard players remove _n_cycles Time 26
scoreboard players add cycle stats 26
scoreboard players add pc_predecoded_hit alu 26
# lui x1, 1073741824
data modify storage computer:cpu x1 set value 1073741824
# addi x1, x1, -1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},-1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:-1}
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 136
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 1073741824
data modify storage computer:cpu x2 set value 1073741824
# addi x2, x2, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:1}
data modify storage computer:cpu x2 set from storage computer:alu result
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 148
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# lui x1, 1082130432
data modify storage computer:cpu x1 set value 1082130432
# fmv.w.x f2, x1
data modify storage computer:cpu pc set value 156
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
# fmsub f24, f0, f1, f2
data modify storage computer:cpu pc set value 160
data modify storage computer:cpu f24 set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f2"}}
execute if data storage computer:cpu {f24:0.0f} run function computer:instruction/fast/float_slow {op:"fmsub",a:"f0",b:"f1",c:"f2",rd:"f24"}
execute if score error stats matches 1.. run return 1
# lui x1, -681340928
data modify storage computer:cpu x1 set value -681340928
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 168
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 646979584
data modify storage computer:cpu x2 set value 646979584
# addi x2, x2, -643
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},-643]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:-643}
data modify storage computer:cpu x2 set from storage computer:alu result
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 180
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# addi x1, x0, 0
data modify storage computer:cpu x1 set value 0
# fmv.w.x f2, x1
data modify storage computer:cpu pc set value 188
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
# fmsub f23, f0, f1, f2
data modify storage computer:cpu pc set value 192
data modify storage computer:cpu f23 set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f2"}}
execute if data storage computer:cpu {f23:0.0f} run function computer:instruction/fast/float_slow {op:"fmsub",a:"f0",b:"f1",c:"f2",rd:"f23"}
execute if score error stats matches 1.. run return 1
# lui x1, 1206984704
data modify storage computer:cpu x1 set value 1206984704
# addi x1, x1, 101
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},101]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:101}
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 204
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 981667840
data modify storage computer:cpu x2 set value 981667840
# addi x2, x2, 623
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},623]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:623}
data modify storage computer:cpu x2 set from storage computer:alu result
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 216
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# lui x1, 1123418112
data modify storage computer:cpu x1 set value 1123418112
# fmv.w.x f2, x1
data modify storage computer:cpu pc set value 224
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
# fmsub f22, f0, f1, f2
data modify storage computer:cpu pc set value 228
data modify storage computer:cpu f22 set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f2"}}
execute if data storage computer:cpu {f22:0.0f} run function computer:instruction/fast/float_slow {op:"fmsub",a:"f0",b:"f1",c:"f2",rd:"f22"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 232
return 1
