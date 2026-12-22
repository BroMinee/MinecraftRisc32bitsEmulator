# flt.s x29, f31, f14
data modify storage computer:cpu rs1_val set from storage computer:cpu f31
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/flt.s
data modify storage computer:cpu x29 set from storage computer:alu result
data modify storage computer:cpu pc set value 1460
return 1
