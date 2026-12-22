# andi x9, x9, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x9
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x9 set from storage computer:alu result
data modify storage computer:cpu pc set value 4996
return 1
