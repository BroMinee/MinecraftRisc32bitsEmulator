# bge x14, x21, -44
execute store result score _rs1 alu run data get storage computer:cpu x14
execute store result score _rs2 alu run data get storage computer:cpu x21
data modify storage computer:cpu pc set value 4104
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 4056
return 1
