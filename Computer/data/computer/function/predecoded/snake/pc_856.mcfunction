# srli x31, x31, 20
data modify storage computer:cpu x31 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x31"},"right":1048576},"right":4096}
data modify storage computer:cpu pc set value 860
return 1
