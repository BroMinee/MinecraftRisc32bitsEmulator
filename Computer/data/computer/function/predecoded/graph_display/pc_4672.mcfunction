# addi x8, x0, 111
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 111
function computer:instruction/addi
data modify storage computer:cpu x8 set from storage computer:alu result
data modify storage computer:cpu pc set value 4676
return 1
