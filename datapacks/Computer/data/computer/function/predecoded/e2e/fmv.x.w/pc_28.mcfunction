# fmv.x.w x4, f1
data modify storage computer:cpu rs1_val set from storage computer:cpu f1
function computer:instruction/fmv.x.w
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x4 set from storage computer:alu result
data modify storage computer:cpu pc set value 32
return 1
