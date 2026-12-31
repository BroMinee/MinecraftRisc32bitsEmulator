# fadd.s f10, f13, f11
data modify storage computer:cpu f10 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f11"}]}
execute if data storage computer:cpu {f10:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f13",b:"f11",c:"f11",rd:"f10"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 372
return 1
