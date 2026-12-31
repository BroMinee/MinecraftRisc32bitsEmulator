# 10 instructions, from pc 0 to 36
execute unless score _n_cycles Time matches 10.. run return fail
scoreboard players remove _n_cycles Time 10
scoreboard players add cycle stats 10
scoreboard players add pc_predecoded_hit alu 10
# addi x1, x0, 31
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 31
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# addi x3, x0, 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 4
function computer:instruction/addi
data modify storage computer:cpu x3 set from storage computer:alu result
# addi x2, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x2 set from storage computer:alu result
# lui x2, 2103336960
data modify storage computer:cpu x2 set value 2103336960
# addi x2, x2, 1561
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value 1561
function computer:instruction/addi
data modify storage computer:cpu x2 set from storage computer:alu result
# sb x2, 0(x0)
data modify storage computer:cpu pc set value 20
data modify storage computer:cpu _mem_addr set from storage computer:cpu x0
data modify storage computer:cpu rs2_val set from storage computer:cpu x2
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:24,rest:4}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:24,rest:4}
# sb x2, 8(x0)
data modify storage computer:cpu pc set value 24
data modify storage computer:alu a set from storage computer:cpu x0
data modify storage computer:alu b set value 8
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x2
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:28,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:28,rest:3}
# sb x2, 4(x0)
data modify storage computer:cpu pc set value 28
data modify storage computer:alu a set from storage computer:cpu x0
data modify storage computer:alu b set value 4
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x2
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:32,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:32,rest:2}
# sb x2, -3(x1)
data modify storage computer:cpu pc set value 32
data modify storage computer:alu a set from storage computer:cpu x1
data modify storage computer:alu b set value -3
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x2
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:36,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:36,rest:1}
# sb x2, -7(x1)
data modify storage computer:cpu pc set value 36
data modify storage computer:alu a set from storage computer:cpu x1
data modify storage computer:alu b set value -7
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x2
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 40
return 1
