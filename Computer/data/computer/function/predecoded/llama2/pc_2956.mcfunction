# srai x12, x14, 31
data modify storage computer:cpu x12 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":1073741824},"right":2}
data modify storage computer:cpu pc set value 2960
return 1
