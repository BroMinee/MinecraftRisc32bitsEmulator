# fnmsub f10, f10, f14, f11
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:negate","input":{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"}]}},{"type":"minecraft:storage","storage":"computer:cpu","path":"f11"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fnmsub",a:"f10",b:"f14",c:"f11",rd:"f10"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f10 set from storage computer:alu result
data modify storage computer:cpu pc set value 11128
return 1
