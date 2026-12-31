# srli x5, x14, 8
data modify storage computer:cpu x5 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":256},"right":16777216}
data modify storage computer:cpu pc set value 10928
return 1
