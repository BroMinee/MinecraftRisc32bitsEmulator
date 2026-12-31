# srai x14, x14, 16
data modify storage computer:cpu x14 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":65536}
data modify storage computer:cpu pc set value 1672
return 1
