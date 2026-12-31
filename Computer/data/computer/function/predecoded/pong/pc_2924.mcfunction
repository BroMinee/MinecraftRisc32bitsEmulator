# or x17, x10, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
data modify storage computer:cpu x17 set compute default integer computer:alu/or_regs
data modify storage computer:cpu pc set value 2928
return 1
