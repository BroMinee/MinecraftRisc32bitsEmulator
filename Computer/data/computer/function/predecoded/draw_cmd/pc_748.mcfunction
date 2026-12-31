# srai x16, x11, 10
data modify storage computer:cpu x16 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":1024}
data modify storage computer:cpu pc set value 752
return 1
