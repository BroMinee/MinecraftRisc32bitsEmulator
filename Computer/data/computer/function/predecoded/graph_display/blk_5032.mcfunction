# 4 instructions, from pc 5032 to 5044
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# sub x13, x14, x10
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x14",b:"x10"}
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x11, x10, 0
data modify storage computer:cpu x11 set from storage computer:cpu x10
# andi x13, x13, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x13 set from storage computer:alu result
# beq x10, x0, 612
execute store result score _rs1 alu run data get storage computer:cpu x10
data modify storage computer:cpu pc set value 5048
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 5656
return 1
