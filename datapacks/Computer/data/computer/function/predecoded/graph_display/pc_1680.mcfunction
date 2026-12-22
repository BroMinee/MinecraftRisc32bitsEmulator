# fcvt.s.w f30, x29
data modify storage computer:cpu rs1_val set from storage computer:cpu x29
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f30 set from storage computer:alu result
data modify storage computer:cpu pc set value 1684
return 1
