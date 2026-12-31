# bge x8, x13, 196
execute store result score _rs1 alu run data get storage computer:cpu x8
execute store result score _rs2 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 6324
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 6516
return 1
