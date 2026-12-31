# fdiv.s f10, f20, f27
data modify storage computer:cpu f10 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f20"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f27"}}
execute if data storage computer:cpu {f10:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f20",b:"f27",c:"f27",rd:"f10"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 3520
return 1
