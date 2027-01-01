# xor x10, x15, x10
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
data modify storage computer:cpu x10 set compute default integer computer:alu/xor_regs
data modify storage computer:cpu pc set value 13408
return 1
