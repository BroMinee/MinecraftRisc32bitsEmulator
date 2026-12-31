# srli x17, x17, 16
data modify storage computer:cpu x17 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x17"},"right":65536},"right":65536}
data modify storage computer:cpu pc set value 6648
return 1
