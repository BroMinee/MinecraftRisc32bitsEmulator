# srli x12, x11, 22
data modify storage computer:cpu x12 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":4194304},"right":1024}
data modify storage computer:cpu pc set value 1320
return 1
