# bne x24, x14, -24
execute store result score _rs1 alu run data get storage computer:cpu x24
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 2380
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 2352
return 1
