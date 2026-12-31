# 2 instructions, from pc 1932 to 1936
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x19, x19, 7
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x19"},7]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x19",imm:7}
data modify storage computer:cpu x19 set from storage computer:alu result
# blt x25, x19, -60
execute store result score _rs1 alu run data get storage computer:cpu x25
execute store result score _rs2 alu run data get storage computer:cpu x19
data modify storage computer:cpu pc set value 1940
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1876
return 1
