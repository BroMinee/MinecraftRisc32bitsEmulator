# fdiv.s f19, f14, f19
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f19
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f19 set from storage computer:alu result
data modify storage computer:cpu pc set value 2320
return 1
