# fadd.s f15, f20, f15
data modify storage computer:cpu rs1_val set from storage computer:cpu f20
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fadd.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
data modify storage computer:cpu pc set value 3800
return 1
