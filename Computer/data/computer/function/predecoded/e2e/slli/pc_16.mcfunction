# slli x5, x2, 15
data modify storage computer:cpu x5 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},"right":65536},32768]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},"right":65536},"right":2},-2147483648]}]}
data modify storage computer:cpu pc set value 20
return 1
