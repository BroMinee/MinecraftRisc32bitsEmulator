# fmadd f0, f7, f0, f15
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f7"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f7",b:"f0",c:"f15",rd:"f0"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
data modify storage computer:cpu pc set value 2088
return 1
