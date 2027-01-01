# 3 instructions, from pc 11480 to 11488
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# fsgnj.s f15, f13, f13
data modify storage computer:cpu rs1_val set from storage computer:cpu f13
data modify storage computer:cpu rs2_val set from storage computer:cpu f13
function computer:instruction/fsgnj.s
data modify storage computer:cpu f15 set from storage computer:alu result
# sub x13, x0, x14
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":0,"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x0",b:"x14"}
data modify storage computer:cpu x13 set from storage computer:alu result
# beq x14, x0, 40
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 11492
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 11528
return 1
