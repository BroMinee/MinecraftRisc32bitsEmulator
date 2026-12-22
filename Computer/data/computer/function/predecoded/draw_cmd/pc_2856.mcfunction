# addi x22, x29, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x29
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x22 set from storage computer:alu result
data modify storage computer:cpu pc set value 2860
return 1
