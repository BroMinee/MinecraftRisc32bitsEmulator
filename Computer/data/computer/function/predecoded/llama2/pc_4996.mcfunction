# fdiv.s f9, f14, f4
data modify storage computer:cpu f9 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f4"}}
execute if data storage computer:cpu {f9:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f14",b:"f4",c:"f4",rd:"f9"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 5000
return 1
