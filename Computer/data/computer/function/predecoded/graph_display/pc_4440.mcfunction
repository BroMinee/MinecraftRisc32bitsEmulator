# addi x5, x6, 0
data modify storage computer:cpu x5 set from storage computer:cpu x6
data modify storage computer:cpu pc set value 4444
return 1
