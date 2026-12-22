# fmadd f15, f15, f30, f14
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f30
data modify storage computer:cpu rs3_val set from storage computer:cpu f14
function computer:instruction/fmadd
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
data modify storage computer:cpu pc set value 2708
return 1
