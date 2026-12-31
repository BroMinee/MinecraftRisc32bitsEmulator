# fmul.s f14, f15, f7
data modify storage computer:cpu f14 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f7"}]}
execute if data storage computer:cpu {f14:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f15",b:"f7",c:"f7",rd:"f14"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 3660
return 1
