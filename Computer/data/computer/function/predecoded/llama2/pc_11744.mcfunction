# or x13, x13, x16
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x16
data modify storage computer:cpu x13 set compute default integer computer:alu/or_regs
data modify storage computer:cpu pc set value 11748
return 1
