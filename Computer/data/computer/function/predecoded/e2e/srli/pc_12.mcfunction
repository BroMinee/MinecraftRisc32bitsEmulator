# srli x4, x2, 2
data modify storage computer:cpu x4 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},"right":4},"right":1073741824}
data modify storage computer:cpu pc set value 16
return 1
