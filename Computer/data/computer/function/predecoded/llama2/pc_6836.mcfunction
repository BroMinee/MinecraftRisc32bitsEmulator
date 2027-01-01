# bge x29, x13, 244
execute store result score _rs1 alu run data get storage computer:cpu x29
execute store result score _rs2 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 6840
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 7080
return 1
