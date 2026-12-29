# bne x15, x14, -744
execute store result score _rs1 alu run data get storage computer:cpu x15
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 4048
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 3300
return 1
