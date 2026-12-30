# srai x4, x2, 2
data modify storage computer:cpu x4 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},"right":4}
data modify storage computer:cpu pc set value 20
return 1
