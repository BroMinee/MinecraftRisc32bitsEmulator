# andi x31, x10, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x31 set from storage computer:alu result
data modify storage computer:cpu pc set value 5344
return 1
