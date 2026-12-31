# srli x15, x15, 3
data modify storage computer:cpu x15 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":8},"right":536870912}
data modify storage computer:cpu pc set value 1256
return 1
