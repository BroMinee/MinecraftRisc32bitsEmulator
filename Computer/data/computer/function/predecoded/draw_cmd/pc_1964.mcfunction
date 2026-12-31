# srai x15, x15, 8
data modify storage computer:cpu x15 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":256}
data modify storage computer:cpu pc set value 1968
return 1
