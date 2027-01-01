# 4 instructions, from pc 10916 to 10928
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# fcvt.s.w f15, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f15 set from storage computer:alu result
# andi x14, x15, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 1
function computer:instruction/andi
data modify storage computer:cpu x14 set from storage computer:alu result
# fdiv.s f15, f14, f15
data modify storage computer:cpu pc set value 10924
data modify storage computer:alu result set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f14",b:"f15",c:"f15",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# beq x14, x0, 32
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 10932
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 10960
return 1
