# fmul.s f28, f14, f6
data modify storage computer:cpu f28 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f6"}]}
execute if data storage computer:cpu {f28:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f14",b:"f6",c:"f6",rd:"f28"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 2824
return 1
