# bne x12, x10, -16
execute store result score _rs1 alu run data get storage computer:cpu x12
execute store result score _rs2 alu run data get storage computer:cpu x10
data modify storage computer:cpu pc set value 4836
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4816
return 1
