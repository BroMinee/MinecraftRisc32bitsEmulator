# fmul.s f9, f26, f26
data modify storage computer:cpu f9 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f26"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f26"}]}
execute if data storage computer:cpu {f9:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f26",b:"f26",c:"f26",rd:"f9"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 196
return 1
