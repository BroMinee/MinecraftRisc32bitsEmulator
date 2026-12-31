# or x27, x15, x12
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
data modify storage computer:cpu x27 set compute default integer computer:alu/or_regs
data modify storage computer:cpu pc set value 5492
return 1
