# fmul.s f3, f3, f10
data modify storage computer:cpu rs1_val set from storage computer:cpu f3
data modify storage computer:cpu rs2_val set from storage computer:cpu f10
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f3 set from storage computer:alu result
data modify storage computer:cpu pc set value 4972
return 1
