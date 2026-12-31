# fsgnj.s f13, f5, f5
data modify storage computer:cpu rs1_val set from storage computer:cpu f5
data modify storage computer:cpu rs2_val set from storage computer:cpu f5
function computer:instruction/fsgnj.s
data modify storage computer:cpu f13 set from storage computer:alu result
data modify storage computer:cpu pc set value 2756
return 1
