# srli x14, x12, 3
data modify storage computer:cpu x14 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},"right":8},"right":536870912}
data modify storage computer:cpu pc set value 10304
return 1
