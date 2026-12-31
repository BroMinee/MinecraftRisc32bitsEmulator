# bge x7, x13, 212
execute store result score _rs1 alu run data get storage computer:cpu x7
execute store result score _rs2 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 6308
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 6516
return 1
