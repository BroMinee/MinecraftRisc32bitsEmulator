# andi x25, x25, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x25
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x25 set from storage computer:alu result
data modify storage computer:cpu pc set value 5096
return 1
