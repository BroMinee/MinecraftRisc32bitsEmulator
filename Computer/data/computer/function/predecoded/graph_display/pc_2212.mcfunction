# fnmsub f15, f15, f29, f14
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f29
data modify storage computer:cpu rs3_val set from storage computer:cpu f14
function computer:instruction/fnmsub
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
data modify storage computer:cpu pc set value 2216
return 1
