# fadd.s f10, f14, f19
data modify storage computer:cpu f10 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f19"}]}
execute if data storage computer:cpu {f10:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f14",b:"f19",c:"f19",rd:"f10"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 2420
return 1
