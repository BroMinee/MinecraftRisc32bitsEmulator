# fdiv.s f8, f14, f3
data modify storage computer:cpu f8 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f3"}}
execute if data storage computer:cpu {f8:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f14",b:"f3",c:"f3",rd:"f8"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 5008
return 1
