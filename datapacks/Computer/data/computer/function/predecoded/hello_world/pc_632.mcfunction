# andi x13, x14, 2
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 2
function computer:instruction/andi
data modify storage computer:cpu x13 set from storage computer:alu result
data modify storage computer:cpu pc set value 636
return 1
