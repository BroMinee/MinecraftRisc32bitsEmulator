# 3 instructions, from pc 5192 to 5200
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# fmul.s f14, f13, f17
data modify storage computer:cpu f14 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f17"}]}
execute if data storage computer:cpu {f14:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f13",b:"f17",c:"f17",rd:"f14"}
execute if score error stats matches 1.. run return 1
# flt.s x15, f15, f14
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/flt.s
data modify storage computer:cpu x15 set from storage computer:alu result
# bne x15, x0, -312
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 5204
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 4888
return 1
