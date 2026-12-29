# bge x0, x8, 68
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x8
data modify storage computer:cpu pc set value 2124
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 2188
return 1
