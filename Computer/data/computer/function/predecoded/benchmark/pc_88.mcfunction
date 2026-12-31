# or x21, x7, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
data modify storage computer:cpu x21 set compute default integer computer:alu/or_regs
data modify storage computer:cpu pc set value 92
return 1
