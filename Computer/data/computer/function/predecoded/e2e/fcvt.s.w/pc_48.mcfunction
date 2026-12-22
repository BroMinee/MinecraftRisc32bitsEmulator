# fcvt.s.w f26, x1
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f26 set from storage computer:alu result
data modify storage computer:cpu pc set value 52
return 1
