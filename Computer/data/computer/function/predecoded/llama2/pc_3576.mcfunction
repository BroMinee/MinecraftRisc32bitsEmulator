# bge x0, x19, 212
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x19
data modify storage computer:cpu pc set value 3580
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 3788
return 1
