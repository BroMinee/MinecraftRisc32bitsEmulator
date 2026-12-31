# fcvt.w.s x14, f13
data modify storage computer:cpu rs1_val set from storage computer:cpu f13
function computer:instruction/fcvt.w.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 7008
return 1
