# fmv.w.x f14, x13
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
data modify storage computer:cpu pc set value 4852
return 1
