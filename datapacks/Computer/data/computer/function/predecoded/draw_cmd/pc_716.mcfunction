# addi x6, x0, 659
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 659
function computer:instruction/addi
data modify storage computer:cpu x6 set from storage computer:alu result
data modify storage computer:cpu pc set value 720
return 1
