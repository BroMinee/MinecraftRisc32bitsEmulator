# srli x8, x8, 16
data modify storage computer:cpu x8 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},"right":65536},"right":65536}
data modify storage computer:cpu pc set value 2376
return 1
