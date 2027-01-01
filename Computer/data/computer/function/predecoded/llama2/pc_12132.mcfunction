# bne x14, x5, -28
execute store result score _rs1 alu run data get storage computer:cpu x14
execute store result score _rs2 alu run data get storage computer:cpu x5
data modify storage computer:cpu pc set value 12136
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 12104
return 1
