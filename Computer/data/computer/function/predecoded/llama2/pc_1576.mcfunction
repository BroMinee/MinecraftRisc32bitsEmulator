# fmul.s f24, f24, f26
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f24"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f26"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f24",b:"f26",c:"f26",rd:"f24"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f24 set from storage computer:alu result
data modify storage computer:cpu pc set value 1580
return 1
