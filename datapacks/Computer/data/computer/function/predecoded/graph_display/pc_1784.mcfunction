# fcvt.s.w f29, x29
data modify storage computer:cpu rs1_val set from storage computer:cpu x29
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f29 set from storage computer:alu result
data modify storage computer:cpu pc set value 1788
return 1
