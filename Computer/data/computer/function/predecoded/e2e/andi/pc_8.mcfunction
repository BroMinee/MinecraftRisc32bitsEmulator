# andi x2, x1, 1175
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value 1175
function computer:instruction/andi
data modify storage computer:cpu x2 set from storage computer:alu result
data modify storage computer:cpu pc set value 12
return 1
