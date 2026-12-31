# fsgnj.s f10, f8, f8
data modify storage computer:cpu rs1_val set from storage computer:cpu f8
data modify storage computer:cpu rs2_val set from storage computer:cpu f8
function computer:instruction/fsgnj.s
data modify storage computer:cpu f10 set from storage computer:alu result
data modify storage computer:cpu pc set value 3464
return 1
