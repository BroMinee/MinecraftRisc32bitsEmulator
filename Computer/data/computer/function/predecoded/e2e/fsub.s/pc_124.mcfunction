# fsub.s f21, f1, f0
data modify storage computer:cpu f21 set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"}}
execute if data storage computer:cpu {f21:0.0f} run function computer:instruction/fast/float_slow {op:"fsub.s",a:"f1",b:"f0",c:"f0",rd:"f21"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 128
return 1
