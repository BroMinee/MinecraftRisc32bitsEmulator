# andi x14, x14, 6
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 6
function computer:instruction/andi
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 840
return 1
