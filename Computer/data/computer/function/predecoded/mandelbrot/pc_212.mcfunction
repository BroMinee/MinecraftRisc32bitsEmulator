# srli x18, x18, 16
data modify storage computer:cpu x18 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x18"},"right":65536},"right":65536}
data modify storage computer:cpu pc set value 216
return 1
