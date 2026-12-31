# 3 instructions, from pc 5844 to 5852
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# sub x14, x13, x10
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x13",b:"x10"}
data modify storage computer:cpu x14 set from storage computer:alu result
# andi x14, x14, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x14 set from storage computer:alu result
# bne x10, x0, -64
execute store result score _rs1 alu run data get storage computer:cpu x10
data modify storage computer:cpu pc set value 5856
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 5788
return 1
