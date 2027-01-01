# fdiv.s f12, f12, f14
data modify storage computer:alu result set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f12"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f12",b:"f14",c:"f14",rd:"f12"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f12 set from storage computer:alu result
data modify storage computer:cpu pc set value 2864
return 1
