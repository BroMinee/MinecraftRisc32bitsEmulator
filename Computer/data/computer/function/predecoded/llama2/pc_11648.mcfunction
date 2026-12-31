# and x15, x15, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
data modify storage computer:cpu x15 set compute default integer computer:alu/and_regs
data modify storage computer:cpu pc set value 11652
return 1
