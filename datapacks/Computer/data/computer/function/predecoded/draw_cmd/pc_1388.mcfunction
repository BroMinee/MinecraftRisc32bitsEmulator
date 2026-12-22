# addi x11, x17, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
data modify storage computer:cpu pc set value 1392
return 1
