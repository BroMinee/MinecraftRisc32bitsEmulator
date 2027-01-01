# fdiv.s f14, f10, f15
data modify storage computer:cpu f14 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"}}
execute if data storage computer:cpu {f14:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f10",b:"f15",c:"f15",rd:"f14"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 10712
return 1
