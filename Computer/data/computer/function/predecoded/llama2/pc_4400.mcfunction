# fsgnj.s f10, f15, f15
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fsgnj.s
data modify storage computer:cpu f10 set from storage computer:alu result
data modify storage computer:cpu pc set value 4404
return 1
