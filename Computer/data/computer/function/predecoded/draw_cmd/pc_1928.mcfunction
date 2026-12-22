# bge x13, x14, 1324
execute store result score _rs1 alu run data get storage computer:cpu x13
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 1932
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 3252
return 1
