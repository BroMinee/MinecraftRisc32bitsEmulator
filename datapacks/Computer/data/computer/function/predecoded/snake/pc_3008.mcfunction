# andi x27, x14, 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 4
function computer:instruction/andi
data modify storage computer:cpu x27 set from storage computer:alu result
data modify storage computer:cpu pc set value 3012
return 1
