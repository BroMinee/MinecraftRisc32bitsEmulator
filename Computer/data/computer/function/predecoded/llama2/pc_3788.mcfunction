# fdiv.s f15, f20, f21
data modify storage computer:cpu f15 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f20"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f21"}}
execute if data storage computer:cpu {f15:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f20",b:"f21",c:"f21",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 3792
return 1
