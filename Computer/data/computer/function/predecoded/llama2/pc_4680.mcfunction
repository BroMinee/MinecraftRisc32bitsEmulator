# fsgnj.s f15, f12, f12
data modify storage computer:cpu rs1_val set from storage computer:cpu f12
data modify storage computer:cpu rs2_val set from storage computer:cpu f12
function computer:instruction/fsgnj.s
data modify storage computer:cpu f15 set from storage computer:alu result
data modify storage computer:cpu pc set value 4684
return 1
