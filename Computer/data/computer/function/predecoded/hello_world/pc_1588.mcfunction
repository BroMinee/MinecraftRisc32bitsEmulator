# andi x27, x14, 32
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 32
function computer:instruction/andi
data modify storage computer:cpu x27 set from storage computer:alu result
data modify storage computer:cpu pc set value 1592
return 1
