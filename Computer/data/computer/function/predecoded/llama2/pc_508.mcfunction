# srai x10, x10, 1
data modify storage computer:cpu x10 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},"right":2}
data modify storage computer:cpu pc set value 512
return 1
