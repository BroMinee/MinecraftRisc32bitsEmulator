# bne x24, x14, -32
execute store result score _rs1 alu run data get storage computer:cpu x24
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 1216
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 1180
return 1
