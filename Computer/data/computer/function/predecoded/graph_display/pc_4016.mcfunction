# addi x24, x21, 0
data modify storage computer:cpu x24 set from storage computer:cpu x21
data modify storage computer:cpu pc set value 4020
return 1
