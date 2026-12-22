# fcvt.wu.s x14, f10
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
function computer:instruction/fcvt.wu.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 6128
return 1
