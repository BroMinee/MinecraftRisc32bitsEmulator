# fmul.s f30, f14, f29
data modify storage computer:cpu f30 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f29"}]}
execute if data storage computer:cpu {f30:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f14",b:"f29",c:"f29",rd:"f30"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 4968
return 1
