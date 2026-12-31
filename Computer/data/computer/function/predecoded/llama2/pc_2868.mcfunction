# fdiv.s f16, f14, f11
data modify storage computer:cpu f16 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f11"}}
execute if data storage computer:cpu {f16:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f14",b:"f11",c:"f11",rd:"f16"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 2872
return 1
