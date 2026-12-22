# addi x19, x0, 116
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 116
function computer:instruction/addi
data modify storage computer:cpu x19 set from storage computer:alu result
data modify storage computer:cpu pc set value 3416
return 1
