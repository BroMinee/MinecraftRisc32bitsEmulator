# 7 instructions, from pc 7952 to 7976
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# lui x13, 1073152
data modify storage computer:cpu x13 set value 1073152
# lw x14, 788(x13)
data modify storage computer:cpu pc set value 7956
data modify storage computer:alu a set from storage computer:cpu x13
data modify storage computer:alu b set value 788
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x15, x12, 3
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu imm set value 3
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# andi x15, x15, -4
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value -4
function computer:instruction/andi
data modify storage computer:cpu x15 set from storage computer:alu result
# add x15, x14, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/add
data modify storage computer:cpu x15 set from storage computer:alu result
# sw x15, 788(x13)
data modify storage computer:cpu pc set value 7972
data modify storage computer:alu a set from storage computer:cpu x13
data modify storage computer:alu b set value 788
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:7976,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:7976,rest:1}
# beq x14, x0, 52
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 7980
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 8028
return 1
