# fnmsub f8, f15, f14, f11
data modify storage computer:cpu f8 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:negate","input":{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"}]}},{"type":"minecraft:storage","storage":"computer:cpu","path":"f11"}]}
execute if data storage computer:cpu {f8:0.0f} run function computer:instruction/fast/float_slow {op:"fnmsub",a:"f15",b:"f14",c:"f11",rd:"f8"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 1168
return 1
