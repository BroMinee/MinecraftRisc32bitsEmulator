# fdiv.s f20, f14, f20
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f20
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f20 set from storage computer:alu result
data modify storage computer:cpu pc set value 2292
return 1
