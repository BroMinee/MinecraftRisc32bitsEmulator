# addi x19, x12, 64
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu imm set value 64
function computer:instruction/addi
data modify storage computer:cpu x19 set from storage computer:alu result
data modify storage computer:cpu pc set value 612
return 1
