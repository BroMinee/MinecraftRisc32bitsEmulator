# addi x9, x20, 0
data modify storage computer:cpu x9 set from storage computer:cpu x20
data modify storage computer:cpu pc set value 840
return 1
