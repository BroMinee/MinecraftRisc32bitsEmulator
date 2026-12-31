# fsgnjn.s f30, f14, f14
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/fsgnjn.s
data modify storage computer:cpu f30 set from storage computer:alu result
data modify storage computer:cpu pc set value 2516
return 1
