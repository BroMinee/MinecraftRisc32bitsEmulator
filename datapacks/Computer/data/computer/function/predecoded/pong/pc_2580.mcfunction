# addi x11, x0, 20
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 20
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
data modify storage computer:cpu pc set value 2584
return 1
