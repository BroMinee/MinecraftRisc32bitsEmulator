# bge x24, x19, -36
execute store result score _rs1 alu run data get storage computer:cpu x24
execute store result score _rs2 alu run data get storage computer:cpu x19
data modify storage computer:cpu pc set value 3272
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 3232
return 1
