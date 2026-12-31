# fmadd f29, f31, f16, f30
data modify storage computer:cpu f29 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f31"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f16"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f30"}]}
execute if data storage computer:cpu {f29:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f31",b:"f16",c:"f30",rd:"f29"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 1812
return 1
