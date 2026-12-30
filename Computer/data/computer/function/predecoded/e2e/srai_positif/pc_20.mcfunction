# srai x5, x2, 15
data modify storage computer:cpu x5 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},"right":32768}
data modify storage computer:cpu pc set value 24
return 1
