# srai x15, x10, 31
data modify storage computer:cpu x15 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},"right":1073741824},"right":2}
data modify storage computer:cpu pc set value 8044
return 1
