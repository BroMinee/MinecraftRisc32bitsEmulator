# srli x6, x6, 16
data modify storage computer:cpu x6 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x6"},"right":65536},"right":65536}
data modify storage computer:cpu pc set value 6584
return 1
