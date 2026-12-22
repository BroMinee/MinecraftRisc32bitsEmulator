# andi x15, x15, 6
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 6
function computer:instruction/andi
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 1336
return 1
