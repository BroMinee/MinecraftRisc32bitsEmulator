# 7 instructions, from pc 3488 to 3512
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# fsgnj.s f10, f19, f19
data modify storage computer:cpu rs1_val set from storage computer:cpu f19
data modify storage computer:cpu rs2_val set from storage computer:cpu f19
function computer:instruction/fsgnj.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f10 set from storage computer:alu result
# sb x9, 0(x10)
data modify storage computer:cpu pc set value 3492
data modify storage computer:cpu _mem_addr set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x9
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:3496,rest:5}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:3496,rest:5}
# sb x19, 1(x10)
data modify storage computer:cpu pc set value 3496
data modify storage computer:alu a set from storage computer:cpu x10
data modify storage computer:alu b set value 1
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x19
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:3500,rest:4}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:3500,rest:4}
# sb x8, 2(x10)
data modify storage computer:cpu pc set value 3500
data modify storage computer:alu a set from storage computer:cpu x10
data modify storage computer:alu b set value 2
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x8
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:3504,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:3504,rest:3}
# sb x9, 3(x10)
data modify storage computer:cpu pc set value 3504
data modify storage computer:alu a set from storage computer:cpu x10
data modify storage computer:alu b set value 3
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x9
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:3508,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:3508,rest:2}
# addi x10, x10, 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value 4
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# jal x1, 2536
data modify storage computer:cpu x1 set value 3516
data modify storage computer:cpu pc set value 6048
return 1
