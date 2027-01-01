# srli x13, x24, 16
data modify storage computer:cpu x13 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x24"},"right":65536},"right":65536}
data modify storage computer:cpu pc set value 7716
return 1
