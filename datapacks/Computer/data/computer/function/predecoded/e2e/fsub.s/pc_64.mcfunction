# fsub.s f25, f1, f0
data modify storage computer:cpu rs1_val set from storage computer:cpu f1
data modify storage computer:cpu rs2_val set from storage computer:cpu f0
function computer:instruction/fsub.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f25 set from storage computer:alu result
data modify storage computer:cpu pc set value 68
return 1
