# bge x11, x25, -2208
execute store result score _rs1 alu run data get storage computer:cpu x11
execute store result score _rs2 alu run data get storage computer:cpu x25
data modify storage computer:cpu pc set value 3724
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1512
return 1
