# addi x19, x8, 0
data modify storage computer:cpu x19 set from storage computer:cpu x8
data modify storage computer:cpu pc set value 11100
return 1
