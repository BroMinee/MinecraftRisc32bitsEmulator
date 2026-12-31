# fsgnj.s f0, f14, f14
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/fsgnj.s
data modify storage computer:cpu f0 set from storage computer:alu result
data modify storage computer:cpu pc set value 2180
return 1
