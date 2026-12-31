# addi x12, x19, 0
data modify storage computer:cpu x12 set from storage computer:cpu x19
data modify storage computer:cpu pc set value 2112
return 1
