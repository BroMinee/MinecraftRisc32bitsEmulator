# fmadd f24, f8, f24, f25
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f8"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f24"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f25"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f8",b:"f24",c:"f25",rd:"f24"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f24 set from storage computer:alu result
data modify storage computer:cpu pc set value 5548
return 1
