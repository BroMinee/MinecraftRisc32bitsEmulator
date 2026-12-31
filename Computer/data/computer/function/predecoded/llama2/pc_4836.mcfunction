# flt.s x15, f13, f0
data modify storage computer:cpu rs1_val set from storage computer:cpu f13
data modify storage computer:cpu rs2_val set from storage computer:cpu f0
function computer:instruction/flt.s
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 4840
return 1
