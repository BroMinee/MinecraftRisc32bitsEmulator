# srli x13, x6, 3
data modify storage computer:cpu x13 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x6"},"right":8},"right":536870912}
data modify storage computer:cpu pc set value 11876
return 1
