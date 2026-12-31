# srli x27, x27, 16
data modify storage computer:cpu x27 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x27"},"right":65536},"right":65536}
data modify storage computer:cpu pc set value 2224
return 1
