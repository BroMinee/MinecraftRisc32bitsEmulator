# addi x10, x5, -46
data modify storage computer:cpu rs1_val set from storage computer:cpu x5
data modify storage computer:cpu imm set value -46
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
data modify storage computer:cpu pc set value 4292
return 1
