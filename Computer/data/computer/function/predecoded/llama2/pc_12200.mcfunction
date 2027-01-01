# bge x14, x30, 760
execute store result score _rs1 alu run data get storage computer:cpu x14
execute store result score _rs2 alu run data get storage computer:cpu x30
data modify storage computer:cpu pc set value 12204
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 12960
return 1
