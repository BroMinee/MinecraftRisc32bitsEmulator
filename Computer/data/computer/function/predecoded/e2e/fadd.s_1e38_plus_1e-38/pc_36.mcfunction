# fadd.s f6, f1, f4
data modify storage computer:cpu rs1_val set from storage computer:cpu f1
data modify storage computer:cpu rs2_val set from storage computer:cpu f4
function computer:instruction/fadd.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f6 set from storage computer:alu result
data modify storage computer:cpu pc set value 40
return 1
