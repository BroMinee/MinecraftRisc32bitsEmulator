# andi x10, x7, 15
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu imm set value 15
function computer:instruction/andi
data modify storage computer:cpu x10 set from storage computer:alu result
data modify storage computer:cpu pc set value 44
return 1
