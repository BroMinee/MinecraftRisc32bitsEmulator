# addi x29, x12, 5
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu imm set value 5
function computer:instruction/addi
data modify storage computer:cpu x29 set from storage computer:alu result
data modify storage computer:cpu pc set value 1796
return 1
