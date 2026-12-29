# bne x10, x16, -20
execute store result score _rs1 alu run data get storage computer:cpu x10
execute store result score _rs2 alu run data get storage computer:cpu x16
data modify storage computer:cpu pc set value 1420
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 1396
return 1
