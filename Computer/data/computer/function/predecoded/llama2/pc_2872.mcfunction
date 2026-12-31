# fmul.s f31, f31, f20
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f31"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f20"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f31",b:"f20",c:"f20",rd:"f31"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f31 set from storage computer:alu result
data modify storage computer:cpu pc set value 2876
return 1
