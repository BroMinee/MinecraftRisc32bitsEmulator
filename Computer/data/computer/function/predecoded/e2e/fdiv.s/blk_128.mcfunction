# 8 instructions, from pc 128 to 156
execute unless score _n_cycles Time matches 8.. run return fail
scoreboard players remove _n_cycles Time 8
scoreboard players add cycle stats 8
scoreboard players add pc_predecoded_hit alu 8
# lui x2, 1084227584
data modify storage computer:cpu x2 set value 1084227584
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 132
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fdiv.s f17, f0, f1
data modify storage computer:cpu pc set value 136
data modify storage computer:cpu f17 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}}
execute if data storage computer:cpu {f17:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f0",b:"f1",c:"f1",rd:"f17"}
execute if score error stats matches 1.. run return 1
# lui x1, 1065353216
data modify storage computer:cpu x1 set value 1065353216
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 144
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 1056964608
data modify storage computer:cpu x2 set value 1056964608
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 152
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fdiv.s f15, f0, f1
data modify storage computer:cpu pc set value 156
data modify storage computer:cpu f15 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}}
execute if data storage computer:cpu {f15:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f0",b:"f1",c:"f1",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 160
return 1
