# fcvt.s.w f11, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f11 set from storage computer:alu result
data modify storage computer:cpu pc set value 608
return 1
