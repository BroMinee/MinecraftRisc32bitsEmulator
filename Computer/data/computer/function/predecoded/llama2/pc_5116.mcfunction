# fmadd f1, f28, f1, f21
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f28"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f21"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f28",b:"f1",c:"f21",rd:"f1"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
data modify storage computer:cpu pc set value 5120
return 1
