# addi x2, x1, 0
data modify storage computer:cpu x2 set from storage computer:cpu x1
data modify storage computer:cpu pc set value 20
return 1
