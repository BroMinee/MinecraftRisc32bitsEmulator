# fsgnj.s f15, f17, f17
data modify storage computer:cpu rs1_val set from storage computer:cpu f17
data modify storage computer:cpu rs2_val set from storage computer:cpu f17
function computer:instruction/fsgnj.s
data modify storage computer:cpu f15 set from storage computer:alu result
data modify storage computer:cpu pc set value 5868
return 1
