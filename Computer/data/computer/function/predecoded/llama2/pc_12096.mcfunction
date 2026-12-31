# bne x16, x15, -8
execute store result score _rs1 alu run data get storage computer:cpu x16
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 12100
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 12088
return 1
