# srli x30, x30, 16
data modify storage computer:cpu x30 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x30"},"right":65536},"right":65536}
data modify storage computer:cpu pc set value 2156
return 1
