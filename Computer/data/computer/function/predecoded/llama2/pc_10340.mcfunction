# fmul.s f10, f2, f3
data modify storage computer:cpu f10 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f2"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f3"}]}
execute if data storage computer:cpu {f10:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f2",b:"f3",c:"f3",rd:"f10"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 10344
return 1
