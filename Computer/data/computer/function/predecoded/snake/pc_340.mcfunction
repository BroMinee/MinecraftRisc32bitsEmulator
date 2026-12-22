# addi x26, x26, 512
data modify storage computer:cpu rs1_val set from storage computer:cpu x26
data modify storage computer:cpu imm set value 512
function computer:instruction/addi
data modify storage computer:cpu x26 set from storage computer:alu result
data modify storage computer:cpu pc set value 344
return 1
