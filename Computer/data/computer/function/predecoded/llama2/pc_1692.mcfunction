# fmul.s f13, f14, f10
data modify storage computer:cpu f13 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"}]}
execute if data storage computer:cpu {f13:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f14",b:"f10",c:"f10",rd:"f13"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 1696
return 1
