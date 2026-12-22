# addi x2, x2, -1964
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value -1964
function computer:instruction/addi
data modify storage computer:cpu x2 set from storage computer:alu result
data modify storage computer:cpu pc set value 120
return 1
