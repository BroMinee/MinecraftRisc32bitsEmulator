# bne x8, x22, -76
execute store result score _rs1 alu run data get storage computer:cpu x8
execute store result score _rs2 alu run data get storage computer:cpu x22
data modify storage computer:cpu pc set value 2384
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 2304
return 1
