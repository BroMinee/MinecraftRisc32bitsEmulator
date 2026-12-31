# fdiv.s f30, f29, f30
data modify storage computer:alu result set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f29"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f30"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f29",b:"f30",c:"f30",rd:"f30"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f30 set from storage computer:alu result
data modify storage computer:cpu pc set value 3820
return 1
