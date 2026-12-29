# fdiv.s f11, f11, f9
data modify storage computer:cpu rs1_val set from storage computer:cpu f11
data modify storage computer:cpu rs2_val set from storage computer:cpu f9
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f11 set from storage computer:alu result
data modify storage computer:cpu pc set value 1568
return 1
