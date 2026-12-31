# srai x6, x10, 10
data modify storage computer:cpu x6 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},"right":1024}
data modify storage computer:cpu pc set value 768
return 1
