# fadd.s f14, f0, f1
data modify storage computer:cpu f14 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]}
execute if data storage computer:cpu {f14:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f0",b:"f1",c:"f1",rd:"f14"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 276
return 1
