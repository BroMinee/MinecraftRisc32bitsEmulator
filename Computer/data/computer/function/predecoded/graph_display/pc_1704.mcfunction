# flt.s x31, f14, f29
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f29
function computer:instruction/flt.s
data modify storage computer:cpu x31 set from storage computer:alu result
data modify storage computer:cpu pc set value 1708
return 1
