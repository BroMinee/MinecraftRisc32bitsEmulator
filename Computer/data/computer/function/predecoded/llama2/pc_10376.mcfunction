# fmul.s f13, f11, f0
data modify storage computer:cpu f13 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f11"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"}]}
execute if data storage computer:cpu {f13:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f11",b:"f0",c:"f0",rd:"f13"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 10380
return 1
