# and x12, x12, x31
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x31
data modify storage computer:cpu x12 set compute default integer computer:alu/and_regs
data modify storage computer:cpu pc set value 752
return 1
