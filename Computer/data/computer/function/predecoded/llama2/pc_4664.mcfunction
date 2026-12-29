# fmul.s f5, f5, f6
data modify storage computer:cpu rs1_val set from storage computer:cpu f5
data modify storage computer:cpu rs2_val set from storage computer:cpu f6
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f5 set from storage computer:alu result
data modify storage computer:cpu pc set value 4668
return 1
