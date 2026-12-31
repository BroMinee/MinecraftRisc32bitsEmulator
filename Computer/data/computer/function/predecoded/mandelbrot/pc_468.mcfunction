# fmul.s f12, f13, f13
data modify storage computer:cpu f12 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"}]}
execute if data storage computer:cpu {f12:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f13",b:"f13",c:"f13",rd:"f12"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 472
return 1
