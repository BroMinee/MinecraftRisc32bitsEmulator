# andi x21, x21, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x21
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x21 set from storage computer:alu result
data modify storage computer:cpu pc set value 5536
return 1
