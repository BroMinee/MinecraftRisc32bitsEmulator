# and x27, x27, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x27
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
data modify storage computer:cpu x27 set compute default integer computer:alu/and_regs
data modify storage computer:cpu pc set value 1372
return 1
