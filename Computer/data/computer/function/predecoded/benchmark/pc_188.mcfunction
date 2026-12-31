# fsub.s f5, f0, f1
data modify storage computer:cpu f5 set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}}
execute if data storage computer:cpu {f5:0.0f} run function computer:instruction/fast/float_slow {op:"fsub.s",a:"f0",b:"f1",c:"f1",rd:"f5"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 192
return 1
