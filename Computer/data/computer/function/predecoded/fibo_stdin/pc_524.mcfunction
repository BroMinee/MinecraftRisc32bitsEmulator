# addi x14, x14, -756
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value -756
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 528
return 1
