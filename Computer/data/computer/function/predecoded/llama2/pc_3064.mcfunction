# bge x0, x8, 40
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x8
data modify storage computer:cpu pc set value 3068
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 3104
return 1
