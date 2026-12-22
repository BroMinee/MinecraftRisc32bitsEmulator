# bne x10, x6, 3412
execute store result score _rs1 alu run data get storage computer:cpu x10
execute store result score _rs2 alu run data get storage computer:cpu x6
data modify storage computer:cpu pc set value 768
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4176
return 1
