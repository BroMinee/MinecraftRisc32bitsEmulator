# flt.s x29, f10, f31
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
data modify storage computer:cpu rs2_val set from storage computer:cpu f31
function computer:instruction/flt.s
data modify storage computer:cpu x29 set from storage computer:alu result
data modify storage computer:cpu pc set value 1448
return 1
