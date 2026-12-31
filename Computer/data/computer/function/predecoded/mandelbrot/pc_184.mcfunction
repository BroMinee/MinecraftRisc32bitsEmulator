# fmul.s f18, f26, f19
data modify storage computer:cpu f18 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f26"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f19"}]}
execute if data storage computer:cpu {f18:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f26",b:"f19",c:"f19",rd:"f18"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 188
return 1
