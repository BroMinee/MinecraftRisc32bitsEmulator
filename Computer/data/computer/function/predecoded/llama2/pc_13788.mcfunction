# srli x13, x14, 16
data modify storage computer:cpu x13 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":65536},"right":65536}
data modify storage computer:cpu pc set value 13792
return 1
