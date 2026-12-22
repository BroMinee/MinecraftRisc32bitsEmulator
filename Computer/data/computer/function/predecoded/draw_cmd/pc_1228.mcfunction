# addi x29, x0, -1095
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value -1095
function computer:instruction/addi
data modify storage computer:cpu x29 set from storage computer:alu result
data modify storage computer:cpu pc set value 1232
return 1
