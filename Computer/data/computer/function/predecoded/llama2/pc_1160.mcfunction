# fdiv.s f13, f21, f10
data modify storage computer:cpu rs1_val set from storage computer:cpu f21
data modify storage computer:cpu rs2_val set from storage computer:cpu f10
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
data modify storage computer:cpu pc set value 1164
return 1
