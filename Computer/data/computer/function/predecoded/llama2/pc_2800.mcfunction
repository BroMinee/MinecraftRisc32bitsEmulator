# fnmadd f14, f14, f9, f13
data modify storage computer:alu result set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:negate","input":{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f9"}]}},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fnmadd",a:"f14",b:"f9",c:"f13",rd:"f14"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
data modify storage computer:cpu pc set value 2804
return 1
