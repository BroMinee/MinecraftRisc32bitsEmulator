# andi x11, x30, -4
data modify storage computer:cpu rs1_val set from storage computer:cpu x30
data modify storage computer:cpu imm set value -4
function computer:instruction/andi
data modify storage computer:cpu x11 set from storage computer:alu result
data modify storage computer:cpu pc set value 10860
return 1
