# fmadd f24, f24, f8, f15
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f24"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f8"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f24",b:"f8",c:"f15",rd:"f24"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f24 set from storage computer:alu result
data modify storage computer:cpu pc set value 6352
return 1
