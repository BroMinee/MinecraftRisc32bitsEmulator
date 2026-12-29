# addi x11, x11, 6
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu imm set value 6
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
data modify storage computer:cpu pc set value 8656
return 1
