# fmv.w.x f19, x17
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f19 set from storage computer:alu result
data modify storage computer:cpu pc set value 260
return 1
