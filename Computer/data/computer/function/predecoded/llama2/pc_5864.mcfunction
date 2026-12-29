# fmul.s f7, f7, f14
data modify storage computer:cpu rs1_val set from storage computer:cpu f7
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f7 set from storage computer:alu result
data modify storage computer:cpu pc set value 5868
return 1
