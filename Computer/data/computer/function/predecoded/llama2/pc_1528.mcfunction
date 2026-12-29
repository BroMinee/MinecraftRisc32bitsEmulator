# fcvt.s.w f26, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f26 set from storage computer:alu result
data modify storage computer:cpu pc set value 1532
return 1
