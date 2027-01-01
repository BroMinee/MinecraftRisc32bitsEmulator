# fmadd f11, f15, f6, f11
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f6"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f11"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f15",b:"f6",c:"f11",rd:"f11"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f11 set from storage computer:alu result
data modify storage computer:cpu pc set value 2264
return 1
