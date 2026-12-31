# or x12, x9, x12
data modify storage computer:cpu rs1_val set from storage computer:cpu x9
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
data modify storage computer:cpu x12 set compute default integer computer:alu/or_regs
data modify storage computer:cpu pc set value 2372
return 1
