# fadd.s f15, f7, f15
data modify storage computer:cpu rs1_val set from storage computer:cpu f7
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fadd.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
data modify storage computer:cpu pc set value 5892
return 1
