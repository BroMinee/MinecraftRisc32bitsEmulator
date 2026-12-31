# fdiv.s f31, f14, f2
data modify storage computer:cpu f31 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f2"}}
execute if data storage computer:cpu {f31:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f14",b:"f2",c:"f2",rd:"f31"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 2844
return 1
