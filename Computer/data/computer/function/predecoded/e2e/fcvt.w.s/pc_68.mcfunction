# fcvt.w.s x26, f0
data modify storage computer:cpu rs1_val set from storage computer:cpu f0
function computer:instruction/fcvt.w.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x26 set from storage computer:alu result
data modify storage computer:cpu pc set value 72
return 1
