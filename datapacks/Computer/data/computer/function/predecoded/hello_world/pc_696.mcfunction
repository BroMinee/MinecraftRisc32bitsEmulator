# andi x13, x14, 8
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 8
function computer:instruction/andi
data modify storage computer:cpu x13 set from storage computer:alu result
data modify storage computer:cpu pc set value 700
return 1
