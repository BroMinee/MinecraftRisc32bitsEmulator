# srli x11, x10, 6
data modify storage computer:cpu x11 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},"right":64},"right":67108864}
data modify storage computer:cpu pc set value 764
return 1
