# flt.s x27, f14, f30
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f30
function computer:instruction/flt.s
data modify storage computer:cpu x27 set from storage computer:alu result
data modify storage computer:cpu pc set value 4072
return 1
