# fdiv.s f23, f30, f23
data modify storage computer:cpu rs1_val set from storage computer:cpu f30
data modify storage computer:cpu rs2_val set from storage computer:cpu f23
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f23 set from storage computer:alu result
data modify storage computer:cpu pc set value 2548
return 1
