# fcvt.w.s x15, f11
data modify storage computer:cpu rs1_val set from storage computer:cpu f11
function computer:instruction/fcvt.w.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 10812
return 1
