# 6 instructions, from pc 5928 to 5948
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# add x11, x12, x13
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/add
data modify storage computer:cpu x11 set from storage computer:alu result
# lbu x11, 319(x11)
data modify storage computer:cpu pc set value 5932
data modify storage computer:alu a set from storage computer:cpu x11
data modify storage computer:alu b set value 319
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x11 set from storage computer:alu result
# addi x17, x0, 7
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 7
function computer:instruction/addi
data modify storage computer:cpu x17 set from storage computer:alu result
# addi x11, x11, -8
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu imm set value -8
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
# andi x11, x11, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x11 set from storage computer:alu result
# bgeu x17, x11, 44
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 5952
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 5992
return 1
