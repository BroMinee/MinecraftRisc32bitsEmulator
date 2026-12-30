# srai x13, x11, 1
data modify storage computer:cpu x13 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":2}
data modify storage computer:cpu pc set value 56
return 1
