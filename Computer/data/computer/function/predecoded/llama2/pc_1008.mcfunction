# fsgnj.s f27, f8, f8
data modify storage computer:cpu rs1_val set from storage computer:cpu f8
data modify storage computer:cpu rs2_val set from storage computer:cpu f8
function computer:instruction/fsgnj.s
data modify storage computer:cpu f27 set from storage computer:alu result
data modify storage computer:cpu pc set value 1012
return 1
