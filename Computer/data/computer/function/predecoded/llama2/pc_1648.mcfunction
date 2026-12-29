# fmsub f13, f23, f15, f13
data modify storage computer:cpu rs1_val set from storage computer:cpu f23
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
data modify storage computer:cpu rs3_val set from storage computer:cpu f13
function computer:instruction/fmsub
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
data modify storage computer:cpu pc set value 1652
return 1
