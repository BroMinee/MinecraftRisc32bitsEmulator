# srli x28, x17, 6
data modify storage computer:cpu x28 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x17"},"right":64},"right":67108864}
data modify storage computer:cpu pc set value 1004
return 1
