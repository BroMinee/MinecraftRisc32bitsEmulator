# andi x10, x13, 63
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu imm set value 63
function computer:instruction/andi
data modify storage computer:cpu x10 set from storage computer:alu result
data modify storage computer:cpu pc set value 1376
return 1
