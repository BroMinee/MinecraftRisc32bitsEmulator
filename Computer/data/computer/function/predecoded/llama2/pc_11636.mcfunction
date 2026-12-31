# andi x13, x17, -4
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu imm set value -4
function computer:instruction/andi
data modify storage computer:cpu x13 set from storage computer:alu result
data modify storage computer:cpu pc set value 11640
return 1
