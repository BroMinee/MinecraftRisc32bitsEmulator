# addi x12, x0, 100
data modify storage computer:cpu x12 set value 100
data modify storage computer:cpu pc set value 44
return 1
