# 4 instructions, from pc 1572 to 1584
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# fdiv.s f24, f25, f10
data modify storage computer:cpu f24 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f25"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"}}
execute if data storage computer:cpu {f24:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f25",b:"f10",c:"f10",rd:"f24"}
execute if score error stats matches 1.. run return 1
# fmul.s f24, f24, f26
data modify storage computer:cpu pc set value 1576
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f24"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f26"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f24",b:"f26",c:"f26",rd:"f24"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f24 set from storage computer:alu result
# fsgnj.s f10, f24, f24
data modify storage computer:cpu rs1_val set from storage computer:cpu f24
data modify storage computer:cpu rs2_val set from storage computer:cpu f24
function computer:instruction/fsgnj.s
data modify storage computer:cpu f10 set from storage computer:alu result
# jal x1, 3532
data modify storage computer:cpu x1 set value 1588
data modify storage computer:cpu pc set value 5116
return 1
