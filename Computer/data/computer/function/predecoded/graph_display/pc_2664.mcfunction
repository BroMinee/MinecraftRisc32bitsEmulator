# fmul.s f18, f18, f19
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f18"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f19"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f18",b:"f19",c:"f19",rd:"f18"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f18 set from storage computer:alu result
data modify storage computer:cpu pc set value 2668
return 1
