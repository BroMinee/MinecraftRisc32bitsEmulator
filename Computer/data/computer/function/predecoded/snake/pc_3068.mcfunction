# or x27, x10, x27
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x27
data modify storage computer:cpu x27 set compute default integer computer:alu/or_regs
data modify storage computer:cpu pc set value 3072
return 1
