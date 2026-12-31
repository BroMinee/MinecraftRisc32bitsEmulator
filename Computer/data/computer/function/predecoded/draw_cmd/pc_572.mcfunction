# addi x13, x9, 0
data modify storage computer:cpu x13 set from storage computer:cpu x9
data modify storage computer:cpu pc set value 576
return 1
