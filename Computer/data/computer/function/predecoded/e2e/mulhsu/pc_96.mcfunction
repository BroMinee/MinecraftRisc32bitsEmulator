# addi x23, x0, -1
data modify storage computer:cpu x23 set value -1
data modify storage computer:cpu pc set value 100
return 1
