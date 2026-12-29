# fdiv.s f5, f10, f5
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
data modify storage computer:cpu rs2_val set from storage computer:cpu f5
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f5 set from storage computer:alu result
data modify storage computer:cpu pc set value 5816
return 1
