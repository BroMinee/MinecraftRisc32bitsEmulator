# 4 instructions, from pc 324 to 336
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# sw x10, 216(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 216
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:328,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:328,rest:3}
# lw x10, 132(x2)
data modify storage computer:cpu pc set value 328
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 132
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x10 set from storage computer:alu result
# addi x11, x0, 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 4
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
# jal x1, 7608
data modify storage computer:cpu x1 set value 340
data modify storage computer:cpu pc set value 7944
return 1
