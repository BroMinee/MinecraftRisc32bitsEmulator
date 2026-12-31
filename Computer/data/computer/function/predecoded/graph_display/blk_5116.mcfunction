# 4 instructions, from pc 5116 to 5128
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# addi x30, x5, -16
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x5"},-16]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x5",imm:-16}
data modify storage computer:cpu x30 set from storage computer:alu result
# sltiu x30, x30, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x30
data modify storage computer:cpu imm set value 1
function computer:instruction/sltiu
data modify storage computer:cpu x30 set from storage computer:alu result
# slli x30, x30, 2
data modify storage computer:cpu x30 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x30"},"right":536870912},4]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x30"},"right":536870912},"right":2},-2147483648]}]}
# bgeu x31, x9, 384
data modify storage computer:cpu rs1_val set from storage computer:cpu x31
data modify storage computer:cpu rs2_val set from storage computer:cpu x9
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 5132
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 5512
return 1
