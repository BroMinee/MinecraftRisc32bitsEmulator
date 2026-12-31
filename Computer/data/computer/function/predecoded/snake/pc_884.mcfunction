# addi x11, x20, 0
data modify storage computer:cpu x11 set from storage computer:cpu x20
data modify storage computer:cpu pc set value 888
return 1
