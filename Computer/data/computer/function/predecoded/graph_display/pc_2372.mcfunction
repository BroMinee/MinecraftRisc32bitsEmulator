# fdiv.s f9, f14, f22
data modify storage computer:cpu f9 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f22"}}
execute if data storage computer:cpu {f9:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f14",b:"f22",c:"f22",rd:"f9"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 2376
return 1
