# bge x6, x14, 432
execute store result score _rs1 alu run data get storage computer:cpu x6
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 2916
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 3344
return 1
