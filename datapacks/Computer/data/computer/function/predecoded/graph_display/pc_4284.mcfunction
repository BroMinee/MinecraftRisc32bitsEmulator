# andi x8, x14, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x8 set from storage computer:alu result
data modify storage computer:cpu pc set value 4288
return 1
