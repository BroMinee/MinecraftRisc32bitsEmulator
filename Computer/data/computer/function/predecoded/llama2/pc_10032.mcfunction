# fdiv.s f11, f10, f11
data modify storage computer:alu result set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f11"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f10",b:"f11",c:"f11",rd:"f11"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f11 set from storage computer:alu result
data modify storage computer:cpu pc set value 10036
return 1
