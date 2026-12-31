# 2 instructions, from pc 1844 to 1848
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# sub x15, x0, x9
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":0,"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x9"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x0",b:"x9"}
data modify storage computer:cpu x15 set from storage computer:alu result
# bge x0, x26, 532
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x26
data modify storage computer:cpu pc set value 1852
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 2380
return 1
