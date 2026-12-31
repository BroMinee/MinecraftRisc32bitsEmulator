# andi x30, x31, -4
data modify storage computer:cpu rs1_val set from storage computer:cpu x31
data modify storage computer:cpu imm set value -4
function computer:instruction/andi
data modify storage computer:cpu x30 set from storage computer:alu result
data modify storage computer:cpu pc set value 11708
return 1
