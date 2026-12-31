# 3 instructions, from pc 10316 to 10324
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# sub x15, x0, x25
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":0,"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x25"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x0",b:"x25"}
data modify storage computer:cpu x15 set from storage computer:alu result
# andi x12, x15, 3
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 3
function computer:instruction/andi
data modify storage computer:cpu x12 set from storage computer:alu result
# beq x12, x0, 76
execute store result score _rs1 alu run data get storage computer:cpu x12
data modify storage computer:cpu pc set value 10328
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 10400
return 1
