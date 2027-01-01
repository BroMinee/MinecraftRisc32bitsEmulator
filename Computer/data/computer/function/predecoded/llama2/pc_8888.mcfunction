# or x15, x5, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x5
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
data modify storage computer:cpu x15 set compute default integer computer:alu/or_regs
data modify storage computer:cpu pc set value 8892
return 1
