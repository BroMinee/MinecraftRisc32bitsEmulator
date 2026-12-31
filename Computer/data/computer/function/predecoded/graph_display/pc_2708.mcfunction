# fdiv.s f14, f15, f29
data modify storage computer:cpu f14 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f29"}}
execute if data storage computer:cpu {f14:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f15",b:"f29",c:"f29",rd:"f14"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 2712
return 1
