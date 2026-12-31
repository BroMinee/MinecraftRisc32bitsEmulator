# 5 instructions, from pc 948 to 964
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# addi x14, x10, -60
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},-60]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x10",imm:-60}
data modify storage computer:cpu x14 set from storage computer:alu result
# slli x14, x14, 16
data modify storage computer:cpu x14 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":32768},65536]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":32768},"right":2},-2147483648]}]}
# srli x14, x14, 16
data modify storage computer:cpu x14 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":65536},"right":65536}
# addi x13, x0, 2
data modify storage computer:cpu x13 set value 2
# bgeu x13, x14, 192
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 968
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 1156
return 1
