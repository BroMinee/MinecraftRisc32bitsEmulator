# srli x14, x14, 24
data modify storage computer:cpu x14 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":16777216},"right":256}
data modify storage computer:cpu pc set value 13800
return 1
