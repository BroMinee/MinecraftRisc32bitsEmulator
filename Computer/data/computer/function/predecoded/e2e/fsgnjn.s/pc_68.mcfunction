# fsgnjn.s f28, f0, f0
data modify storage computer:cpu rs1_val set from storage computer:cpu f0
data modify storage computer:cpu rs2_val set from storage computer:cpu f0
function computer:instruction/fsgnjn.s
data modify storage computer:cpu f28 set from storage computer:alu result
data modify storage computer:cpu pc set value 72
return 1
