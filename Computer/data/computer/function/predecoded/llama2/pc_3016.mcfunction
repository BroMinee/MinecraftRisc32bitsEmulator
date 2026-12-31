# addi x19, x15, 0
data modify storage computer:cpu x19 set from storage computer:cpu x15
data modify storage computer:cpu pc set value 3020
return 1
