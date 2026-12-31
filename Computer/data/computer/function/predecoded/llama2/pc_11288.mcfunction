# slli x16, x16, 8
data modify storage computer:cpu x16 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x16"},"right":8388608},256]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x16"},"right":8388608},"right":2},-2147483648]}]}
data modify storage computer:cpu pc set value 11292
return 1
