# addi x12, x18, 0
data modify storage computer:cpu x12 set from storage computer:cpu x18
data modify storage computer:cpu pc set value 3784
return 1
