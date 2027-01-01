# srli x14, x13, 4
data modify storage computer:cpu x14 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":16},"right":268435456}
data modify storage computer:cpu pc set value 12740
return 1
