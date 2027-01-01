# or x25, x25, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x25
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
data modify storage computer:cpu x25 set compute default integer computer:alu/or_regs
data modify storage computer:cpu pc set value 4172
return 1
