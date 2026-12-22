# fnmadd f27, f0, f1, f2
data modify storage computer:cpu rs1_val set from storage computer:cpu f0
data modify storage computer:cpu rs2_val set from storage computer:cpu f1
data modify storage computer:cpu rs3_val set from storage computer:cpu f2
function computer:instruction/fnmadd
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f27 set from storage computer:alu result
data modify storage computer:cpu pc set value 132
return 1
