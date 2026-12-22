# bge x19, x21, 304
execute store result score _rs1 alu run data get storage computer:cpu x19
execute store result score _rs2 alu run data get storage computer:cpu x21
data modify storage computer:cpu pc set value 3860
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 4160
return 1
