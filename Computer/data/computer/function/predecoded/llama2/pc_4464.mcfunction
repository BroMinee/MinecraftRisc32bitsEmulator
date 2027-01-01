# srli x22, x22, 16
data modify storage computer:cpu x22 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x22"},"right":65536},"right":65536}
data modify storage computer:cpu pc set value 4468
return 1
