# feq.s x15, f10, f14
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/feq.s
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 10788
return 1
