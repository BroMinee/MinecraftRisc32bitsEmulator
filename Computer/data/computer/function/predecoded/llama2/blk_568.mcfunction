# 6 instructions, from pc 568 to 588
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# lui x8, 12288
data modify storage computer:cpu x8 set value 12288
# sw x9, 884(x2)
data modify storage computer:cpu pc set value 572
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 884
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x9
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:576,rest:4}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:576,rest:4}
# sw x19, 876(x2)
data modify storage computer:cpu pc set value 576
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 876
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x19
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:580,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:580,rest:3}
# sw x21, 868(x2)
data modify storage computer:cpu pc set value 580
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 868
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x21
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:584,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:584,rest:2}
# addi x8, x8, -1120
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu imm set value -1120
function computer:instruction/addi
data modify storage computer:cpu x8 set from storage computer:alu result
# addi x9, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x9 set from storage computer:alu result
data modify storage computer:cpu pc set value 592
return 1
