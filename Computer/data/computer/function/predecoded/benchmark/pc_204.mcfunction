# fmsub f9, f0, f1, f2
data modify storage computer:cpu f9 set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f2"}}
execute if data storage computer:cpu {f9:0.0f} run function computer:instruction/fast/float_slow {op:"fmsub",a:"f0",b:"f1",c:"f2",rd:"f9"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 208
return 1
