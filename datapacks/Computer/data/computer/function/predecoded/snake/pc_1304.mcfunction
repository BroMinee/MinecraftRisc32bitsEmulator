# addi x6, x6, 512
data modify storage computer:cpu rs1_val set from storage computer:cpu x6
data modify storage computer:cpu imm set value 512
function computer:instruction/addi
data modify storage computer:cpu x6 set from storage computer:alu result
data modify storage computer:cpu pc set value 1308
return 1
