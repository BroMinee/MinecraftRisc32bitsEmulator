# srli x25, x25, 16
data modify storage computer:cpu x25 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x25"},"right":65536},"right":65536}
data modify storage computer:cpu pc set value 3232
return 1
