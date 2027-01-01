# or x16, x16, x6
data modify storage computer:cpu rs1_val set from storage computer:cpu x16
data modify storage computer:cpu rs2_val set from storage computer:cpu x6
data modify storage computer:cpu x16 set compute default integer computer:alu/or_regs
data modify storage computer:cpu pc set value 14600
return 1
