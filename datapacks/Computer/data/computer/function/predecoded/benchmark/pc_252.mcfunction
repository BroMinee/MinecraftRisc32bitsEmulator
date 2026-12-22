# fcvt.s.wu f18, x16
data modify storage computer:cpu rs1_val set from storage computer:cpu x16
function computer:instruction/fcvt.s.wu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f18 set from storage computer:alu result
data modify storage computer:cpu pc set value 256
return 1
