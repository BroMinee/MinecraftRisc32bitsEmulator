# srai x13, x13, 8
data modify storage computer:cpu x13 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":256}
data modify storage computer:cpu pc set value 2048
return 1
