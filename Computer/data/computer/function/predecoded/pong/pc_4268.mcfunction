# addi x28, x28, -1700
data modify storage computer:cpu rs1_val set from storage computer:cpu x28
data modify storage computer:cpu imm set value -1700
function computer:instruction/addi
data modify storage computer:cpu x28 set from storage computer:alu result
data modify storage computer:cpu pc set value 4272
return 1
