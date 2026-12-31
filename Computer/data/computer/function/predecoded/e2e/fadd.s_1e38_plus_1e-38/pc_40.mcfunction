# fadd.s f7, f4, f1
data modify storage computer:cpu f7 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f4"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]}
execute if data storage computer:cpu {f7:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f4",b:"f1",c:"f1",rd:"f7"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 44
return 1
