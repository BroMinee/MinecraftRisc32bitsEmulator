# slli x16, x16, 23
data modify storage computer:cpu x16 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x16"},"right":256},8388608]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x16"},"right":256},"right":2},-2147483648]}]}
data modify storage computer:cpu pc set value 4956
return 1
