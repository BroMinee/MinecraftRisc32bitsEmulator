# fnmadd f21, f0, f1, f2
data modify storage computer:cpu f21 set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:negate","input":{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]}},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f2"}}
execute if data storage computer:cpu {f21:0.0f} run function computer:instruction/fast/float_slow {op:"fnmadd",a:"f0",b:"f1",c:"f2",rd:"f21"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 260
return 1
