# fdiv.s f20, f29, f3
data modify storage computer:cpu f20 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f29"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f3"}}
execute if data storage computer:cpu {f20:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f29",b:"f3",c:"f3",rd:"f20"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 3764
return 1
