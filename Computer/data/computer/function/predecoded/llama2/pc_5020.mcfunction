# fmul.s f13, f13, f28
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f28"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f13",b:"f28",c:"f28",rd:"f13"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
data modify storage computer:cpu pc set value 5024
return 1
