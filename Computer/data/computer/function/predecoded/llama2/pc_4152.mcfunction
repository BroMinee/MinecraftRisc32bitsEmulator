# andi x15, x15, 127
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 127
function computer:instruction/andi
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 4156
return 1
