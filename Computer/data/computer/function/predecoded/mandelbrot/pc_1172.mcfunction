# srli x31, x31, 16
data modify storage computer:cpu x31 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x31"},"right":65536},"right":65536}
data modify storage computer:cpu pc set value 1176
return 1
