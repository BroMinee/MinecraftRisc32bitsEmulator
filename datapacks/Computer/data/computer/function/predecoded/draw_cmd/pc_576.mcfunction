# addi x14, x8, 96
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu imm set value 96
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 580
return 1
