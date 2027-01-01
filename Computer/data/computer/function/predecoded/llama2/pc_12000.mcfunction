# and x13, x13, x12
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
data modify storage computer:cpu x13 set compute default integer computer:alu/and_regs
data modify storage computer:cpu pc set value 12004
return 1
