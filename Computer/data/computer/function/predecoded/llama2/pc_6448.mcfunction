# andi x17, x17, -16
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu imm set value -16
function computer:instruction/andi
data modify storage computer:cpu x17 set from storage computer:alu result
data modify storage computer:cpu pc set value 6452
return 1
