# fdiv.s f30, f30, f9
data modify storage computer:cpu rs1_val set from storage computer:cpu f30
data modify storage computer:cpu rs2_val set from storage computer:cpu f9
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f30 set from storage computer:alu result
data modify storage computer:cpu pc set value 2684
return 1
