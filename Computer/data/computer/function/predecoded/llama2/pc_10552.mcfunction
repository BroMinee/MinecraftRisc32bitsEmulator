# fsgnjn.s f10, f10, f10
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
data modify storage computer:cpu rs2_val set from storage computer:cpu f10
function computer:instruction/fsgnjn.s
data modify storage computer:cpu f10 set from storage computer:alu result
data modify storage computer:cpu pc set value 10556
return 1
