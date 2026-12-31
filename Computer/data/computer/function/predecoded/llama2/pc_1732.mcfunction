# fmul.s f11, f15, f13
data modify storage computer:cpu f11 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"}]}
execute if data storage computer:cpu {f11:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f15",b:"f13",c:"f13",rd:"f11"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 1736
return 1
