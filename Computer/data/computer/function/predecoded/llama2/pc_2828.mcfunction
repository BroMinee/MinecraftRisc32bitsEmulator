# fsgnj.s f13, f11, f11
data modify storage computer:cpu rs1_val set from storage computer:cpu f11
data modify storage computer:cpu rs2_val set from storage computer:cpu f11
function computer:instruction/fsgnj.s
data modify storage computer:cpu f13 set from storage computer:alu result
data modify storage computer:cpu pc set value 2832
return 1
