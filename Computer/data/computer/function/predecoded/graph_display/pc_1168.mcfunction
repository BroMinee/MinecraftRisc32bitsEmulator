# fmadd f19, f15, f14, f12
data modify storage computer:cpu f19 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f12"}]}
execute if data storage computer:cpu {f19:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f15",b:"f14",c:"f12",rd:"f19"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 1172
return 1
