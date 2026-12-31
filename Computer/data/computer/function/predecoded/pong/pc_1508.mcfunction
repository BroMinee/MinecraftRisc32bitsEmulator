# srli x11, x13, 31
data modify storage computer:cpu x11 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":1073741824},"right":2},"right":2}
data modify storage computer:cpu pc set value 1512
return 1
