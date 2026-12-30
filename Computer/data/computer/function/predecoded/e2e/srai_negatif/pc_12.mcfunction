# srai x3, x3, 1
data modify storage computer:cpu x3 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x3"},"right":2}
data modify storage computer:cpu pc set value 16
return 1
