# addi x24, x10, 0
data modify storage computer:cpu x24 set from storage computer:cpu x10
data modify storage computer:cpu pc set value 2000
return 1
