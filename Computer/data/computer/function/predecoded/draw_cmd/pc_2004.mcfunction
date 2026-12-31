# srai x14, x14, 8
data modify storage computer:cpu x14 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":256}
data modify storage computer:cpu pc set value 2008
return 1
