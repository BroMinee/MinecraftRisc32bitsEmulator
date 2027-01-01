# fmul.s f14, f10, f3
data modify storage computer:cpu f14 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f3"}]}
execute if data storage computer:cpu {f14:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f10",b:"f3",c:"f3",rd:"f14"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 11152
return 1
