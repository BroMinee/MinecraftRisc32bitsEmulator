# andi x12, x12, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x12 set from storage computer:alu result
data modify storage computer:cpu pc set value 4656
return 1
