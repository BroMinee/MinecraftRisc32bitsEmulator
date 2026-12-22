# fmadd f30, f29, f31, f30
data modify storage computer:cpu rs1_val set from storage computer:cpu f29
data modify storage computer:cpu rs2_val set from storage computer:cpu f31
data modify storage computer:cpu rs3_val set from storage computer:cpu f30
function computer:instruction/fmadd
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f30 set from storage computer:alu result
data modify storage computer:cpu pc set value 3112
return 1
