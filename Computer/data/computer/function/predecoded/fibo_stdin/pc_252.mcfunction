# addi x13, x10, 0
data modify storage computer:cpu x13 set from storage computer:cpu x10
data modify storage computer:cpu pc set value 256
return 1
