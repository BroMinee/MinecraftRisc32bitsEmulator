# 4 instructions, from pc 9480 to 9492
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# addi x15, x12, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu imm set value -1
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x14, x0, 5
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 5
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# andi x11, x11, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x11 set from storage computer:alu result
# bgeu x14, x15, 224
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 9496
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 9716
return 1
