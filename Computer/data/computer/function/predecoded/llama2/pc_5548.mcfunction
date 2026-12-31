# fmadd f23, f31, f23, f24
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f31"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f23"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f24"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f31",b:"f23",c:"f24",rd:"f23"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f23 set from storage computer:alu result
data modify storage computer:cpu pc set value 5552
return 1
