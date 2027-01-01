# srli x14, x24, 8
data modify storage computer:cpu x14 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x24"},"right":256},"right":16777216}
data modify storage computer:cpu pc set value 7708
return 1
