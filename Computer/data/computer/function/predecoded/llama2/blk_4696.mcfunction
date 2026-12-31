# 3 instructions, from pc 4696 to 4704
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# fmul.s f11, f14, f16
data modify storage computer:cpu f11 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f16"}]}
execute if data storage computer:cpu {f11:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f14",b:"f16",c:"f16",rd:"f11"}
execute if score error stats matches 1.. run return 1
# flt.s x15, f15, f11
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f11
function computer:instruction/flt.s
data modify storage computer:cpu x15 set from storage computer:alu result
# beq x15, x0, 152
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 4708
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 4856
return 1
