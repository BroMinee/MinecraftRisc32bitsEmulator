# flt.s x27, f29, f31
data modify storage computer:cpu rs1_val set from storage computer:cpu f29
data modify storage computer:cpu rs2_val set from storage computer:cpu f31
function computer:instruction/flt.s
data modify storage computer:cpu x27 set from storage computer:alu result
data modify storage computer:cpu pc set value 2440
return 1
