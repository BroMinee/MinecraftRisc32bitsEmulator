# feq.s x29, f14, f29
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f29
function computer:instruction/feq.s
data modify storage computer:cpu x29 set from storage computer:alu result
data modify storage computer:cpu pc set value 1672
return 1
