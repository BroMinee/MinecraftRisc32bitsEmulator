# fmadd f26, f26, f25, f15
data modify storage computer:cpu rs1_val set from storage computer:cpu f26
data modify storage computer:cpu rs2_val set from storage computer:cpu f25
data modify storage computer:cpu rs3_val set from storage computer:cpu f15
function computer:instruction/fmadd
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f26 set from storage computer:alu result
data modify storage computer:cpu pc set value 168
return 1
