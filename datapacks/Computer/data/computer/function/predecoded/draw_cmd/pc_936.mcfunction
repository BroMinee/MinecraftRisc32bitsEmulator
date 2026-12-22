# addi x11, x11, -1794
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu imm set value -1794
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
data modify storage computer:cpu pc set value 940
return 1
