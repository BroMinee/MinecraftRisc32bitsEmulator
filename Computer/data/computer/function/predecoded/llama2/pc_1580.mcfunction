# fsgnj.s f10, f24, f24
data modify storage computer:cpu rs1_val set from storage computer:cpu f24
data modify storage computer:cpu rs2_val set from storage computer:cpu f24
function computer:instruction/fsgnj.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f10 set from storage computer:alu result
data modify storage computer:cpu pc set value 1584
return 1
