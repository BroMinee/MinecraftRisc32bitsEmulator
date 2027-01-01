# addi x19, x17, 0
data modify storage computer:cpu x19 set from storage computer:cpu x17
data modify storage computer:cpu pc set value 2008
return 1
