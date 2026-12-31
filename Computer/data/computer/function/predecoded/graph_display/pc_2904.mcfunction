# fdiv.s f30, f29, f22
data modify storage computer:cpu f30 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f29"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f22"}}
execute if data storage computer:cpu {f30:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f29",b:"f22",c:"f22",rd:"f30"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 2908
return 1
