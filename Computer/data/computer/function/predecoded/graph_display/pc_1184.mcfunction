# fsub.s f9, f19, f8
data modify storage computer:cpu f9 set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f19"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f8"}}
execute if data storage computer:cpu {f9:0.0f} run function computer:instruction/fast/float_slow {op:"fsub.s",a:"f19",b:"f8",c:"f8",rd:"f9"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 1188
return 1
