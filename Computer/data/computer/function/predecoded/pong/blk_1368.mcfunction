# 7 instructions, from pc 1368 to 1392
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# srai x14, x11, 31
data modify storage computer:cpu x14 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":1073741824},"right":2}
# srli x14, x14, 30
data modify storage computer:cpu x14 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":1073741824},"right":4}
# add x15, x11, x14
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x11",b:"x14"}
data modify storage computer:cpu x15 set from storage computer:alu result
# andi x15, x15, 3
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 3
function computer:instruction/andi
data modify storage computer:cpu x15 set from storage computer:alu result
# sub x15, x15, x14
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x15",b:"x14"}
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x14, x0, 1
data modify storage computer:cpu x14 set value 1
# blt x14, x15, -564
execute store result score _rs1 alu run data get storage computer:cpu x14
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 1396
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 828
return 1
