# addi x26, x13, 0
data modify storage computer:cpu x26 set from storage computer:cpu x13
data modify storage computer:cpu pc set value 4004
return 1
