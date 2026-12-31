# srai x17, x29, 10
data modify storage computer:cpu x17 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x29"},"right":1024}
data modify storage computer:cpu pc set value 736
return 1
