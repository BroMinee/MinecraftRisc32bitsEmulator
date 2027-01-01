# fmv.w.x f2, x0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
data modify storage computer:cpu pc set value 6000
return 1
