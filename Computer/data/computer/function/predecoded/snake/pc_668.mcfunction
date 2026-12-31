# srli x13, x13, 20
data modify storage computer:cpu x13 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":1048576},"right":4096}
data modify storage computer:cpu pc set value 672
return 1
