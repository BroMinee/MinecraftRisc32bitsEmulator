# or x12, x7, x12
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
data modify storage computer:cpu x12 set compute default integer computer:alu/or_regs
data modify storage computer:cpu pc set value 8848
return 1
