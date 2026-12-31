# fmul.s f14, f13, f17
data modify storage computer:cpu f14 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f17"}]}
execute if data storage computer:cpu {f14:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f13",b:"f17",c:"f17",rd:"f14"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 4852
return 1
