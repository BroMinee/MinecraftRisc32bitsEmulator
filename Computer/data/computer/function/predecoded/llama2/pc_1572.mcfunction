# fdiv.s f24, f25, f10
data modify storage computer:cpu rs1_val set from storage computer:cpu f25
data modify storage computer:cpu rs2_val set from storage computer:cpu f10
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f24 set from storage computer:alu result
data modify storage computer:cpu pc set value 1576
return 1
