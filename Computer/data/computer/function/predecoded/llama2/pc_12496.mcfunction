# srli x14, x13, 24
data modify storage computer:cpu x14 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":16777216},"right":256}
data modify storage computer:cpu pc set value 12500
return 1
