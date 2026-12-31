# slli x22, x22, 2
data modify storage computer:cpu x22 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x22"},"right":536870912},4]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x22"},"right":536870912},"right":2},-2147483648]}]}
data modify storage computer:cpu pc set value 5704
return 1
