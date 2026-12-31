# srli x19, x19, 16
data modify storage computer:cpu x19 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x19"},"right":65536},"right":65536}
data modify storage computer:cpu pc set value 172
return 1
