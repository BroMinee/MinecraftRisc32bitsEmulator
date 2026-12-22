# fcvt.w.s x19, f15
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
function computer:instruction/fcvt.w.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x19 set from storage computer:alu result
data modify storage computer:cpu pc set value 1292
return 1
