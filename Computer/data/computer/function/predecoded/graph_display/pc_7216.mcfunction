# srli x7, x7, 16
data modify storage computer:cpu x7 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x7"},"right":65536},"right":65536}
data modify storage computer:cpu pc set value 7220
return 1
