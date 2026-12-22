# andi x12, x15, 32
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 32
function computer:instruction/andi
data modify storage computer:cpu x12 set from storage computer:alu result
data modify storage computer:cpu pc set value 6692
return 1
