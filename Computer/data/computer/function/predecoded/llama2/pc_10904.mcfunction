# fsub.s f10, f15, f14
data modify storage computer:cpu f10 set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"}}
execute if data storage computer:cpu {f10:0.0f} run function computer:instruction/fast/float_slow {op:"fsub.s",a:"f15",b:"f14",c:"f14",rd:"f10"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 10908
return 1
