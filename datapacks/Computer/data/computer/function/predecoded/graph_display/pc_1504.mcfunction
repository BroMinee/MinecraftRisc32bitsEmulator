# fadd.s f30, f30, f29
data modify storage computer:cpu rs1_val set from storage computer:cpu f30
data modify storage computer:cpu rs2_val set from storage computer:cpu f29
function computer:instruction/fadd.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f30 set from storage computer:alu result
data modify storage computer:cpu pc set value 1508
return 1
