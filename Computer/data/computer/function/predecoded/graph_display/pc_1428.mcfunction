# fcvt.w.s x11, f31
data modify storage computer:cpu rs1_val set from storage computer:cpu f31
function computer:instruction/fcvt.w.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x11 set from storage computer:alu result
data modify storage computer:cpu pc set value 1432
return 1
