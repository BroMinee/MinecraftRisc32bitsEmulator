# fmv.w.x f4, x3
data modify storage computer:cpu rs1_val set from storage computer:cpu x3
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f4 set from storage computer:alu result
data modify storage computer:cpu pc set value 28
return 1
