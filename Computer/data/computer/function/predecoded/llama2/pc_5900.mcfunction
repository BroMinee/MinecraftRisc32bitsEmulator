# fadd.s f15, f6, f15
data modify storage computer:cpu rs1_val set from storage computer:cpu f6
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fadd.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
data modify storage computer:cpu pc set value 5904
return 1
