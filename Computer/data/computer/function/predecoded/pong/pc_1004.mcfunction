# addi x13, x15, 0
data modify storage computer:cpu x13 set from storage computer:cpu x15
data modify storage computer:cpu pc set value 1008
return 1
