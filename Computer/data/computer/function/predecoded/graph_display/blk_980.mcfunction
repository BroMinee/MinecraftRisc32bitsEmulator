# 4 instructions, from pc 980 to 992
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# slli x29, x29, 2
data modify storage computer:cpu x29 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x29"},"right":536870912},4]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x29"},"right":536870912},"right":2},-2147483648]}]}
# add x29, x29, x28
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x29"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x29",b:"x28"}
data modify storage computer:cpu x29 set from storage computer:alu result
# lw x29, 0(x29)
data modify storage computer:cpu pc set value 988
data modify storage computer:cpu _mem_addr set from storage computer:cpu x29
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x29 set from storage computer:alu result
# jalr x0, 0(x29)
data modify storage computer:cpu pc set value 992
data modify storage computer:cpu rs1_val set from storage computer:cpu x29
data modify storage computer:cpu imm set value 0
function computer:instruction/jalr
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set from storage computer:alu result
execute if data storage computer:alu {result: 0} run scoreboard players set done stats 1
return 1
