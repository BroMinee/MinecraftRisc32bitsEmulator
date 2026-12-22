# bge x14, x8, 1380
execute store result score _rs1 alu run data get storage computer:cpu x14
execute store result score _rs2 alu run data get storage computer:cpu x8
data modify storage computer:cpu pc set value 1148
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 2524
return 1
