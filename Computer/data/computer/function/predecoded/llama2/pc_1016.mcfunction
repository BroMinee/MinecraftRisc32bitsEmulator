# addi x19, x18, 0
data modify storage computer:cpu x19 set from storage computer:cpu x18
data modify storage computer:cpu pc set value 1020
return 1
