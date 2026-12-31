# 10 instructions, from pc 0 to 36
execute unless score _n_cycles Time matches 10.. run return fail
scoreboard players remove _n_cycles Time 10
scoreboard players add cycle stats 10
scoreboard players add pc_predecoded_hit alu 10
# addi x1, x0, 42
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 42
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# fcvt.s.wu f31, x1
data modify storage computer:cpu pc set value 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fcvt.s.wu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f31 set from storage computer:alu result
# addi x1, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# fcvt.s.wu f30, x1
data modify storage computer:cpu pc set value 12
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fcvt.s.wu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f30 set from storage computer:alu result
# addi x1, x0, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# fcvt.s.wu f29, x1
data modify storage computer:cpu pc set value 20
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fcvt.s.wu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f29 set from storage computer:alu result
# addi x1, x0, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value -1
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# fcvt.s.wu f28, x1
data modify storage computer:cpu pc set value 28
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fcvt.s.wu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f28 set from storage computer:alu result
# lui x1, -2147483648
data modify storage computer:cpu x1 set value -2147483648
# fcvt.s.wu f27, x1
data modify storage computer:cpu pc set value 36
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fcvt.s.wu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f27 set from storage computer:alu result
data modify storage computer:cpu pc set value 40
return 1
