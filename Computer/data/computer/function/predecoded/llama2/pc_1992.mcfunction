# flt.s x14, f8, f14
data modify storage computer:cpu rs1_val set from storage computer:cpu f8
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/flt.s
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 1996
return 1
