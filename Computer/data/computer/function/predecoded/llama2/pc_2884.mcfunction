# fmul.s f30, f30, f31
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f30"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f31"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f30",b:"f31",c:"f31",rd:"f30"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f30 set from storage computer:alu result
data modify storage computer:cpu pc set value 2888
return 1
