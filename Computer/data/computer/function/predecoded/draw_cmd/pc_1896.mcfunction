# bge x14, x15, 1316
execute store result score _rs1 alu run data get storage computer:cpu x14
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 1900
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 3212
return 1
