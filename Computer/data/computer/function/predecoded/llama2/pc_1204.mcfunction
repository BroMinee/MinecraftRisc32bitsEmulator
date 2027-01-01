# fsgnj.s f10, f19, f19
data modify storage computer:cpu rs1_val set from storage computer:cpu f19
data modify storage computer:cpu rs2_val set from storage computer:cpu f19
function computer:instruction/fsgnj.s
data modify storage computer:cpu f10 set from storage computer:alu result
data modify storage computer:cpu pc set value 1208
return 1
