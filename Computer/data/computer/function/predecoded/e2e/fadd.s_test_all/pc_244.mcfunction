# fadd.s f15, f1, f0
data modify storage computer:cpu f15 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"}]}
execute if data storage computer:cpu {f15:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f1",b:"f0",c:"f0",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 248
return 1
