# fmul.s f9, f9, f30
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f9"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f30"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f9",b:"f30",c:"f30",rd:"f9"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f9 set from storage computer:alu result
data modify storage computer:cpu pc set value 2904
return 1
