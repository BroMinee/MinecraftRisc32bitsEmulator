# and x22, x7, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
data modify storage computer:cpu x22 set compute default integer computer:alu/and_regs
data modify storage computer:cpu pc set value 96
return 1
