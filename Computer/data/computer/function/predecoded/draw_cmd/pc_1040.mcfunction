# bge x0, x28, 76
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x28
data modify storage computer:cpu pc set value 1044
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1116
return 1
