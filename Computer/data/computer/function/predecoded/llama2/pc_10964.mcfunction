# fsub.s f13, f13, f15
data modify storage computer:alu result set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fsub.s",a:"f13",b:"f15",c:"f15",rd:"f13"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
data modify storage computer:cpu pc set value 10968
return 1
