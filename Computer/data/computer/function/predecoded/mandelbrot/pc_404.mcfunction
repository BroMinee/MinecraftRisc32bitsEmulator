# fadd.s f10, f12, f11
data modify storage computer:cpu f10 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f12"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f11"}]}
execute if data storage computer:cpu {f10:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f12",b:"f11",c:"f11",rd:"f10"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 408
return 1
