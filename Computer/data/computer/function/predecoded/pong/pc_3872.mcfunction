# or x27, x18, x27
data modify storage computer:cpu rs1_val set from storage computer:cpu x18
data modify storage computer:cpu rs2_val set from storage computer:cpu x27
data modify storage computer:cpu x27 set compute default integer computer:alu/or_regs
data modify storage computer:cpu pc set value 3876
return 1
