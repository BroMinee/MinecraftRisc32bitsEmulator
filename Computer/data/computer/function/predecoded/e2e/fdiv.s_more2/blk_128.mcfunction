# 10 instructions, from pc 128 to 164
execute unless score _n_cycles Time matches 10.. run return fail
scoreboard players remove _n_cycles Time 10
scoreboard players add cycle stats 10
scoreboard players add pc_predecoded_hit alu 10
# lui x2, 1092616192
data modify storage computer:cpu x2 set value 1092616192
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 132
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fdiv.s f22, f0, f1
data modify storage computer:cpu pc set value 136
data modify storage computer:cpu f22 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}}
execute if data storage computer:cpu {f22:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f0",b:"f1",c:"f1",rd:"f22"}
execute if score error stats matches 1.. run return 1
# lui x1, 1036832768
data modify storage computer:cpu x1 set value 1036832768
# addi x1, x1, -819
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},-819]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:-819}
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 148
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 1036832768
data modify storage computer:cpu x2 set value 1036832768
# addi x2, x2, -819
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},-819]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:-819}
data modify storage computer:cpu x2 set from storage computer:alu result
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 160
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fdiv.s f21, f0, f1
data modify storage computer:cpu pc set value 164
data modify storage computer:cpu f21 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}}
execute if data storage computer:cpu {f21:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f0",b:"f1",c:"f1",rd:"f21"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 168
return 1
