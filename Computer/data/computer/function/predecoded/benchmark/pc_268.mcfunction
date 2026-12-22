# fle.s x19, f3, f1
data modify storage computer:cpu rs1_val set from storage computer:cpu f3
data modify storage computer:cpu rs2_val set from storage computer:cpu f1
function computer:instruction/fle.s
data modify storage computer:cpu x19 set from storage computer:alu result
data modify storage computer:cpu pc set value 272
return 1
