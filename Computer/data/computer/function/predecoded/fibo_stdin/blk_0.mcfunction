# 3 instructions, from pc 0 to 8
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x2, x2, -320
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value -320
function computer:instruction/addi
data modify storage computer:cpu x2 set from storage computer:alu result
# sw x1, 316(x2)
data modify storage computer:cpu pc set value 4
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 316
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x1
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:8,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:8,rest:1}
# jal x1, 272
data modify storage computer:cpu x1 set value 12
data modify storage computer:cpu pc set value 280
return 1
