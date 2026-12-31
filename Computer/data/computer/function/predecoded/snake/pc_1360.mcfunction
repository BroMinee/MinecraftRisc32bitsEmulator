# and x17, x17, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
data modify storage computer:cpu x17 set compute default integer computer:alu/and_regs
data modify storage computer:cpu pc set value 1364
return 1
