# srli x9, x9, 16
data modify storage computer:cpu x9 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x9"},"right":65536},"right":65536}
data modify storage computer:cpu pc set value 7472
return 1
