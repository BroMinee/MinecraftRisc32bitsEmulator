# slli x30, x30, 10
data modify storage computer:cpu x30 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x30"},"right":2097152},1024]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x30"},"right":2097152},"right":2},-2147483648]}]}
data modify storage computer:cpu pc set value 1100
return 1
