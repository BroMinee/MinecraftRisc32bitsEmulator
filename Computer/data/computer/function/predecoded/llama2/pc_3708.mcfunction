# bge x10, x25, 32
execute store result score _rs1 alu run data get storage computer:cpu x10
execute store result score _rs2 alu run data get storage computer:cpu x25
data modify storage computer:cpu pc set value 3712
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 3740
return 1
