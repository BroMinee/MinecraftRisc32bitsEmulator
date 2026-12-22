# addi x23, x23, 768
data modify storage computer:cpu rs1_val set from storage computer:cpu x23
data modify storage computer:cpu imm set value 768
function computer:instruction/addi
data modify storage computer:cpu x23 set from storage computer:alu result
data modify storage computer:cpu pc set value 444
return 1
