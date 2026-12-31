# addi x21, x19, 0
data modify storage computer:cpu x21 set from storage computer:cpu x19
data modify storage computer:cpu pc set value 4024
return 1
