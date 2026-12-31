# fdiv.s f19, f14, f23
data modify storage computer:cpu f19 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f23"}}
execute if data storage computer:cpu {f19:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f14",b:"f23",c:"f23",rd:"f19"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 2364
return 1
