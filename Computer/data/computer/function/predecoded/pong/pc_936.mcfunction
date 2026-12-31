# and x14, x14, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
data modify storage computer:cpu x14 set compute default integer computer:alu/and_regs
data modify storage computer:cpu pc set value 940
return 1
