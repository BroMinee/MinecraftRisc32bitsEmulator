# fdiv.s f13, f21, f10
data modify storage computer:cpu f13 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f21"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"}}
execute if data storage computer:cpu {f13:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f21",b:"f10",c:"f10",rd:"f13"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 1164
return 1
