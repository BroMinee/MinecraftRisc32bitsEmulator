# fle.s x15, f15, f14
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/fle.s
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 10844
return 1
