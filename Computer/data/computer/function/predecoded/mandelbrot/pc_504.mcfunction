# fmul.s f13, f12, f12
data modify storage computer:cpu f13 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f12"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f12"}]}
execute if data storage computer:cpu {f13:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f12",b:"f12",c:"f12",rd:"f13"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 508
return 1
