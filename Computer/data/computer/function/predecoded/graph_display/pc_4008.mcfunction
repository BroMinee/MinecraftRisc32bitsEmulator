# addi x19, x21, 0
data modify storage computer:cpu x19 set from storage computer:cpu x21
data modify storage computer:cpu pc set value 4012
return 1
