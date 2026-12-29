# beq x13, x12, -1056
execute store result score _rs1 alu run data get storage computer:cpu x13
execute store result score _rs2 alu run data get storage computer:cpu x12
data modify storage computer:cpu pc set value 4272
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 3212
return 1
