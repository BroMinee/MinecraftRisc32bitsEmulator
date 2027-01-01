# fmul.s f4, f4, f5
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f4"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f5"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f4",b:"f5",c:"f5",rd:"f4"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f4 set from storage computer:alu result
data modify storage computer:cpu pc set value 11272
return 1
