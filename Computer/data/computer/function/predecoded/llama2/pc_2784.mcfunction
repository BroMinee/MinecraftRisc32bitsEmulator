# fcvt.w.s x13, f14
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
function computer:instruction/fcvt.w.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
data modify storage computer:cpu pc set value 2788
return 1
