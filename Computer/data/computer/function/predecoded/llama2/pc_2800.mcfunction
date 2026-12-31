# fmadd f13, f14, f13, f11
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f11"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f14",b:"f13",c:"f11",rd:"f13"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
data modify storage computer:cpu pc set value 2804
return 1
