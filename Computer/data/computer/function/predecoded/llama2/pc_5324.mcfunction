# srli x14, x15, 14
data modify storage computer:cpu x14 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":16384},"right":262144}
data modify storage computer:cpu pc set value 5328
return 1
