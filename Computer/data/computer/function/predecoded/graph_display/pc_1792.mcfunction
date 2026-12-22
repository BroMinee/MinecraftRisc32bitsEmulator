# fdiv.s f29, f15, f29
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f29
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f29 set from storage computer:alu result
data modify storage computer:cpu pc set value 1796
return 1
