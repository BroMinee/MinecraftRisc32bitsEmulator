# fmul.s f10, f1, f10
data modify storage computer:cpu rs1_val set from storage computer:cpu f1
data modify storage computer:cpu rs2_val set from storage computer:cpu f10
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f10 set from storage computer:alu result
data modify storage computer:cpu pc set value 4996
return 1
