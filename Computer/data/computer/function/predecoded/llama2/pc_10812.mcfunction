# fcvt.s.w f13, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f13 set from storage computer:alu result
data modify storage computer:cpu pc set value 10816
return 1
