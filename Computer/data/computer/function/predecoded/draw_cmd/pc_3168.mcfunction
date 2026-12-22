# bne x8, x15, -368
execute store result score _rs1 alu run data get storage computer:cpu x8
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 3172
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 2800
return 1
