# srai x13, x13, 16
data modify storage computer:cpu x13 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":65536}
data modify storage computer:cpu pc set value 1132
return 1
