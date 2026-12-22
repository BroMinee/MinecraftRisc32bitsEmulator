# bge x14, x15, 856
execute store result score _rs1 alu run data get storage computer:cpu x14
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 2416
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 3268
return 1
