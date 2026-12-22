# bge x22, x19, -100
execute store result score _rs1 alu run data get storage computer:cpu x22
execute store result score _rs2 alu run data get storage computer:cpu x19
data modify storage computer:cpu pc set value 1296
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1192
return 1
