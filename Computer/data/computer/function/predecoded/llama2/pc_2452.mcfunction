# bne x25, x15, -12
execute store result score _rs1 alu run data get storage computer:cpu x25
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 2456
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 2440
return 1
