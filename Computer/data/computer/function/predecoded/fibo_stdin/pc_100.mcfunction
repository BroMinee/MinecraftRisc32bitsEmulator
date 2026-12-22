# addi x10, x10, -772
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value -772
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
data modify storage computer:cpu pc set value 104
return 1
