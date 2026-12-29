# fsgnjn.s f10, f9, f9
data modify storage computer:cpu rs1_val set from storage computer:cpu f9
data modify storage computer:cpu rs2_val set from storage computer:cpu f9
function computer:instruction/fsgnjn.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f10 set from storage computer:alu result
data modify storage computer:cpu pc set value 2692
return 1
