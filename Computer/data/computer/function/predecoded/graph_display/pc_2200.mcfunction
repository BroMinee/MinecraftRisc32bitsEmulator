# fdiv.s f15, f14, f29
data modify storage computer:cpu f15 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f29"}}
execute if data storage computer:cpu {f15:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f14",b:"f29",c:"f29",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 2204
return 1
