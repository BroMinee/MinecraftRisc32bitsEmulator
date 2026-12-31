# fdiv.s f15, f14, f10
data modify storage computer:cpu f15 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"}}
execute if data storage computer:cpu {f15:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f14",b:"f10",c:"f10",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 6880
return 1
