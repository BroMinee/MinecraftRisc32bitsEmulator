# fsub.s f10, f10, f8
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
data modify storage computer:cpu rs2_val set from storage computer:cpu f8
function computer:instruction/fsub.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f10 set from storage computer:alu result
data modify storage computer:cpu pc set value 2040
return 1
