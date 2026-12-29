# fdiv.s f1, f14, f1
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f1
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
data modify storage computer:cpu pc set value 4968
return 1
