# fsgnj.s f14, f10, f10
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
data modify storage computer:cpu rs2_val set from storage computer:cpu f10
function computer:instruction/fsgnj.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
data modify storage computer:cpu pc set value 5556
return 1
