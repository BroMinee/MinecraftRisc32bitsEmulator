# srli x12, x12, 16
data modify storage computer:cpu x12 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},"right":65536},"right":65536}
data modify storage computer:cpu pc set value 1140
return 1
