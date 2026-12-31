# or x15, x18, x19
data modify storage computer:cpu rs1_val set from storage computer:cpu x18
data modify storage computer:cpu rs2_val set from storage computer:cpu x19
data modify storage computer:cpu x15 set compute default integer computer:alu/or_regs
data modify storage computer:cpu pc set value 2868
return 1
