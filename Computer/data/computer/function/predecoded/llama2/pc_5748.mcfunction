# fmadd f14, f15, f6, f5
data modify storage computer:cpu f14 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f6"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f5"}]}
execute if data storage computer:cpu {f14:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f15",b:"f6",c:"f5",rd:"f14"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 5752
return 1
