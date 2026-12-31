# fadd.s f15, f14, f12
data modify storage computer:cpu f15 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f12"}]}
execute if data storage computer:cpu {f15:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f14",b:"f12",c:"f12",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 2828
return 1
