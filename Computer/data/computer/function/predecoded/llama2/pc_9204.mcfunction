# srli x29, x29, 16
data modify storage computer:cpu x29 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x29"},"right":65536},"right":65536}
data modify storage computer:cpu pc set value 9208
return 1
