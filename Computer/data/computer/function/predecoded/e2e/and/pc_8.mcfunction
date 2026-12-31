# and x3, x1, x2
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu rs2_val set from storage computer:cpu x2
data modify storage computer:cpu x3 set compute default integer computer:alu/and_regs
data modify storage computer:cpu pc set value 12
return 1
