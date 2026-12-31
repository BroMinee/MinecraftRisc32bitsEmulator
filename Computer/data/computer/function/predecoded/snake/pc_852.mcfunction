# slli x31, x31, 20
data modify storage computer:cpu x31 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x31"},"right":2048},1048576]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x31"},"right":2048},"right":2},-2147483648]}]}
data modify storage computer:cpu pc set value 856
return 1
