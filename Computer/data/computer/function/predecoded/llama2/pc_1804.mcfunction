# bge x13, x24, -64
execute store result score _rs1 alu run data get storage computer:cpu x13
execute store result score _rs2 alu run data get storage computer:cpu x24
data modify storage computer:cpu pc set value 1808
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1740
return 1
