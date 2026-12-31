# srli x8, x10, 3
data modify storage computer:cpu x8 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},"right":8},"right":536870912}
data modify storage computer:cpu pc set value 6324
return 1
