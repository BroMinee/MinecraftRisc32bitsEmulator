# bge x0, x15, 2608
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 1416
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 4020
return 1
