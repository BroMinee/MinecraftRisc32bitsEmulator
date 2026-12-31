# bne x15, x14, -944
execute store result score _rs1 alu run data get storage computer:cpu x15
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 4400
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 3452
return 1
