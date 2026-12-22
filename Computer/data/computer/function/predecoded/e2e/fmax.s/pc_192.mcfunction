# fmax.s f19, f0, f1
data modify storage computer:cpu rs1_val set from storage computer:cpu f0
data modify storage computer:cpu rs2_val set from storage computer:cpu f1
function computer:instruction/fmax.s
data modify storage computer:cpu f19 set from storage computer:alu result
data modify storage computer:cpu pc set value 196
return 1
