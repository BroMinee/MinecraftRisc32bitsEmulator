# fadd.s f6, f1, f4
data modify storage computer:cpu f6 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f4"}]}
execute if data storage computer:cpu {f6:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f1",b:"f4",c:"f4",rd:"f6"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 40
return 1
