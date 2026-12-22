# fmul.s f21, f21, f9
data modify storage computer:cpu rs1_val set from storage computer:cpu f21
data modify storage computer:cpu rs2_val set from storage computer:cpu f9
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f21 set from storage computer:alu result
data modify storage computer:cpu pc set value 2372
return 1
