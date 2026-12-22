# andi x20, x28, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x28
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x20 set from storage computer:alu result
data modify storage computer:cpu pc set value 1012
return 1
