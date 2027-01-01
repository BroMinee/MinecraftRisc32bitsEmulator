# fcvt.s.w f22, x21
data modify storage computer:cpu rs1_val set from storage computer:cpu x21
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f22 set from storage computer:alu result
data modify storage computer:cpu pc set value 5104
return 1
