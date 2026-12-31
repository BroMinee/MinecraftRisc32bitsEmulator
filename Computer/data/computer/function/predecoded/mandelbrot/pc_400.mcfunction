# fmul.s f11, f15, f15
data modify storage computer:cpu f11 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"}]}
execute if data storage computer:cpu {f11:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f15",b:"f15",c:"f15",rd:"f11"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 404
return 1
