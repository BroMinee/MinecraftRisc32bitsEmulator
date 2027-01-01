# bne x9, x26, -60
execute store result score _rs1 alu run data get storage computer:cpu x9
execute store result score _rs2 alu run data get storage computer:cpu x26
data modify storage computer:cpu pc set value 7580
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 7516
return 1
