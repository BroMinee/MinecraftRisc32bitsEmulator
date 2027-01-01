# fcvt.s.w f15, x13
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f15 set from storage computer:alu result
data modify storage computer:cpu pc set value 11368
return 1
