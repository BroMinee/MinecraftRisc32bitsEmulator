# srai x15, x15, 31
data modify storage computer:cpu x15 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":1073741824},"right":2}
data modify storage computer:cpu pc set value 900
return 1
