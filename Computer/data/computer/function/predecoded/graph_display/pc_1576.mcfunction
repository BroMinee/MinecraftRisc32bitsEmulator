# fmul.s f30, f31, f14
data modify storage computer:cpu f30 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f31"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"}]}
execute if data storage computer:cpu {f30:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f31",b:"f14",c:"f14",rd:"f30"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 1580
return 1
