# fcvt.s.w f9, x8
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f9 set from storage computer:alu result
data modify storage computer:cpu pc set value 3752
return 1
