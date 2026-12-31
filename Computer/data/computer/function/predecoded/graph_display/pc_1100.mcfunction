# fsub.s f15, f12, f14
data modify storage computer:cpu f15 set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f12"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"}}
execute if data storage computer:cpu {f15:0.0f} run function computer:instruction/fast/float_slow {op:"fsub.s",a:"f12",b:"f14",c:"f14",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 1104
return 1
