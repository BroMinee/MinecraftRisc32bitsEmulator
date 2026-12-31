# fdiv.s f20, f14, f20
data modify storage computer:alu result set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f20"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f14",b:"f20",c:"f20",rd:"f20"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f20 set from storage computer:alu result
data modify storage computer:cpu pc set value 2292
return 1
