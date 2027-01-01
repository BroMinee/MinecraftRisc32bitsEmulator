# fsgnj.s f21, f10, f10
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
data modify storage computer:cpu rs2_val set from storage computer:cpu f10
function computer:instruction/fsgnj.s
data modify storage computer:cpu f21 set from storage computer:alu result
data modify storage computer:cpu pc set value 1260
return 1
