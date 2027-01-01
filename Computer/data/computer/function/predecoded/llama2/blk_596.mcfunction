# 5 instructions, from pc 596 to 612
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# rem x15, x9, x8
data modify storage computer:cpu rs1_val set from storage computer:cpu x9
data modify storage computer:cpu rs2_val set from storage computer:cpu x8
function computer:instruction/rem
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# fsgnj.s f10, f18, f18
data modify storage computer:cpu rs1_val set from storage computer:cpu f18
data modify storage computer:cpu rs2_val set from storage computer:cpu f18
function computer:instruction/fsgnj.s
data modify storage computer:cpu f10 set from storage computer:alu result
# fcvt.s.w f11, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f11 set from storage computer:alu result
# fdiv.s f11, f11, f8
data modify storage computer:cpu pc set value 608
data modify storage computer:alu result set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f11"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f8"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f11",b:"f8",c:"f8",rd:"f11"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f11 set from storage computer:alu result
# jal x1, 10156
data modify storage computer:cpu x1 set value 616
data modify storage computer:cpu pc set value 10768
return 1
