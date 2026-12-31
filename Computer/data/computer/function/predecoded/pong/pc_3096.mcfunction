# srli x28, x28, 16
data modify storage computer:cpu x28 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},"right":65536},"right":65536}
data modify storage computer:cpu pc set value 3100
return 1
