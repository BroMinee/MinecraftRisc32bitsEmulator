# fmadd f14, f14, f21, f20
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f21
data modify storage computer:cpu rs3_val set from storage computer:cpu f20
function computer:instruction/fmadd
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
data modify storage computer:cpu pc set value 308
return 1
