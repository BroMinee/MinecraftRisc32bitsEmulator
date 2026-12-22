# addi x25, x5, -3
data modify storage computer:cpu rs1_val set from storage computer:cpu x5
data modify storage computer:cpu imm set value -3
function computer:instruction/addi
data modify storage computer:cpu x25 set from storage computer:alu result
data modify storage computer:cpu pc set value 5092
return 1
