# addi x29, x29, -3
data modify storage computer:cpu rs1_val set from storage computer:cpu x29
data modify storage computer:cpu imm set value -3
function computer:instruction/addi
data modify storage computer:cpu x29 set from storage computer:alu result
data modify storage computer:cpu pc set value 960
return 1
