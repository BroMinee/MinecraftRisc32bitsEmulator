# addi x12, x23, 0
data modify storage computer:cpu x12 set from storage computer:cpu x23
data modify storage computer:cpu pc set value 7720
return 1
