# and x13, x13, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
data modify storage computer:cpu x13 set compute default integer computer:alu/and_regs
data modify storage computer:cpu pc set value 12340
return 1
