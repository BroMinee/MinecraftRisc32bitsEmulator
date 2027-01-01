# addi x12, x15, 0
data modify storage computer:cpu x12 set from storage computer:cpu x15
data modify storage computer:cpu pc set value 11800
return 1
