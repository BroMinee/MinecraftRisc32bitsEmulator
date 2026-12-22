# andi x13, x13, 3
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu imm set value 3
function computer:instruction/andi
data modify storage computer:cpu x13 set from storage computer:alu result
data modify storage computer:cpu pc set value 396
return 1
