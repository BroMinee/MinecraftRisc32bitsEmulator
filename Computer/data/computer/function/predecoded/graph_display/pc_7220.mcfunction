# srli x5, x5, 16
data modify storage computer:cpu x5 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x5"},"right":65536},"right":65536}
data modify storage computer:cpu pc set value 7224
return 1
