# fmax.s f16, f4, f5
data modify storage computer:cpu rs1_val set from storage computer:cpu f4
data modify storage computer:cpu rs2_val set from storage computer:cpu f5
function computer:instruction/fmax.s
data modify storage computer:cpu f16 set from storage computer:alu result
data modify storage computer:cpu pc set value 236
return 1
