# fsgnj.s f13, f14, f14
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/fsgnj.s
data modify storage computer:cpu f13 set from storage computer:alu result
data modify storage computer:cpu pc set value 2164
return 1
