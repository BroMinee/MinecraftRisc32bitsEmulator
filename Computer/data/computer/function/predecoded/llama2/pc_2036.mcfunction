# fsub.s f10, f10, f8
data modify storage computer:alu result set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f8"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fsub.s",a:"f10",b:"f8",c:"f8",rd:"f10"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f10 set from storage computer:alu result
data modify storage computer:cpu pc set value 2040
return 1
