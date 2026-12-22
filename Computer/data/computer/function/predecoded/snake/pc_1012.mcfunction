# andi x27, x17, 63
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu imm set value 63
function computer:instruction/andi
data modify storage computer:cpu x27 set from storage computer:alu result
data modify storage computer:cpu pc set value 1016
return 1
