# or x12, x18, x12
data modify storage computer:cpu rs1_val set from storage computer:cpu x18
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
data modify storage computer:cpu x12 set compute default integer computer:alu/or_regs
data modify storage computer:cpu pc set value 1044
return 1
