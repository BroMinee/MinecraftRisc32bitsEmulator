# addi x22, x23, 0
data modify storage computer:cpu x22 set from storage computer:cpu x23
data modify storage computer:cpu pc set value 1088
return 1
