# srli x26, x26, 16
data modify storage computer:cpu x26 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x26"},"right":65536},"right":65536}
data modify storage computer:cpu pc set value 7508
return 1
