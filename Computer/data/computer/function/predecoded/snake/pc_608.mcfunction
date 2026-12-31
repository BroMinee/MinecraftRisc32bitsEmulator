# srli x19, x25, 2
data modify storage computer:cpu x19 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x25"},"right":4},"right":1073741824}
data modify storage computer:cpu pc set value 612
return 1
