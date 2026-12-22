# addi x27, x12, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x27 set from storage computer:alu result
data modify storage computer:cpu pc set value 1352
return 1
