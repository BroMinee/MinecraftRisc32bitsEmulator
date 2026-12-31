# fmadd f21, f21, f29, f22
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f21"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f29"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f22"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f21",b:"f29",c:"f22",rd:"f21"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f21 set from storage computer:alu result
data modify storage computer:cpu pc set value 5812
return 1
