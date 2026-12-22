# addi x15, x15, -736
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value -736
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 3304
return 1
