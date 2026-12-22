# bge x7, x10, 32
execute store result score _rs1 alu run data get storage computer:cpu x7
execute store result score _rs2 alu run data get storage computer:cpu x10
data modify storage computer:cpu pc set value 296
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 324
return 1
