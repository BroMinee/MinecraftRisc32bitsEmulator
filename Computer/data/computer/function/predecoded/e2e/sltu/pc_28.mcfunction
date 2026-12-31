# addi x8, x0, 42
data modify storage computer:cpu x8 set value 42
data modify storage computer:cpu pc set value 32
return 1
