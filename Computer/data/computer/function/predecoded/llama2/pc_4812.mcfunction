# bne x12, x14, -152
execute store result score _rs1 alu run data get storage computer:cpu x12
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 4816
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4660
return 1
