# andi x26, x6, 3
data modify storage computer:cpu rs1_val set from storage computer:cpu x6
data modify storage computer:cpu imm set value 3
function computer:instruction/andi
data modify storage computer:cpu x26 set from storage computer:alu result
data modify storage computer:cpu pc set value 636
return 1
