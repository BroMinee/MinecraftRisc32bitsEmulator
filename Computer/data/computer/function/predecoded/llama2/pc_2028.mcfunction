# addi x24, x24, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x24
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x24 set from storage computer:alu result
data modify storage computer:cpu pc set value 2032
return 1
