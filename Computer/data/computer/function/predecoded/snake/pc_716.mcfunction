# srli x11, x10, 2
data modify storage computer:cpu x11 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},"right":4},"right":1073741824}
data modify storage computer:cpu pc set value 720
return 1
