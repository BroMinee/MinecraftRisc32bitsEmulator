# andi x29, x29, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x29
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x29 set from storage computer:alu result
data modify storage computer:cpu pc set value 904
return 1
