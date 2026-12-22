# fcvt.w.s x15, f4
data modify storage computer:cpu rs1_val set from storage computer:cpu f4
function computer:instruction/fcvt.w.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 240
return 1
