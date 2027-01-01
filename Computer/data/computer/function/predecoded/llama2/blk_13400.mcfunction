# 4 instructions, from pc 13400 to 13412
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# srai x15, x10, 31
data modify storage computer:cpu x15 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},"right":1073741824},"right":2}
# xor x10, x15, x10
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
data modify storage computer:cpu x10 set compute default integer computer:alu/xor_regs
# sub x10, x10, x15
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x10",b:"x15"}
data modify storage computer:cpu x10 set from storage computer:alu result
# jalr x0, 0(x1)
data modify storage computer:cpu pc set value 13412
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value 0
function computer:instruction/jalr
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set from storage computer:alu result
execute if data storage computer:alu {result: 0} run scoreboard players set done stats 1
return 1
