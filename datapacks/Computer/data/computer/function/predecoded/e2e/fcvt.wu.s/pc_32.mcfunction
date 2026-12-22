# fcvt.wu.s x29, f0
data modify storage computer:cpu rs1_val set from storage computer:cpu f0
function computer:instruction/fcvt.wu.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x29 set from storage computer:alu result
data modify storage computer:cpu pc set value 36
return 1
