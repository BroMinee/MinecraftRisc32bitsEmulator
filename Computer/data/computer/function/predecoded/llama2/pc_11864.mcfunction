# addi x12, x13, 0
data modify storage computer:cpu x12 set from storage computer:cpu x13
data modify storage computer:cpu pc set value 11868
return 1
