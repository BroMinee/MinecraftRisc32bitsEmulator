# srli x8, x10, 5
data modify storage computer:cpu x8 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},"right":32},"right":134217728}
data modify storage computer:cpu pc set value 6136
return 1
