# addi x1, x0, -5
data modify storage computer:cpu x1 set value -5
data modify storage computer:cpu pc set value 64
return 1
