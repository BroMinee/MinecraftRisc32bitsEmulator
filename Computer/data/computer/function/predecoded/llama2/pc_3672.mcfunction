# bge x16, x25, -2232
execute store result score _rs1 alu run data get storage computer:cpu x16
execute store result score _rs2 alu run data get storage computer:cpu x25
data modify storage computer:cpu pc set value 3676
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1440
return 1
