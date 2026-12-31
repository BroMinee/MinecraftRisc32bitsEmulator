# fmsub f13, f23, f15, f13
data modify storage computer:alu result set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f23"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"}]},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmsub",a:"f23",b:"f15",c:"f13",rd:"f13"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
data modify storage computer:cpu pc set value 1652
return 1
