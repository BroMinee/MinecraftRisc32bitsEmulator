# fdiv.s f4, f10, f4
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
data modify storage computer:cpu rs2_val set from storage computer:cpu f4
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f4 set from storage computer:alu result
data modify storage computer:cpu pc set value 4608
return 1
