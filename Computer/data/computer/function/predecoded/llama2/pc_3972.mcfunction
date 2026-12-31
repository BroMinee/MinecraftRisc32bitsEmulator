# bne x13, x14, 136
execute store result score _rs1 alu run data get storage computer:cpu x13
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 3976
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4108
return 1
