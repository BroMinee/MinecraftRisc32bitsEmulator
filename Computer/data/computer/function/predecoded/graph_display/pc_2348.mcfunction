# fdiv.s f20, f14, f24
data modify storage computer:cpu f20 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f24"}}
execute if data storage computer:cpu {f20:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f14",b:"f24",c:"f24",rd:"f20"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 2352
return 1
