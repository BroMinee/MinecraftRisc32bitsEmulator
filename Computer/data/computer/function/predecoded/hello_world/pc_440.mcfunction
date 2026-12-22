# beq x14, x5, -44
execute store result score _rs1 alu run data get storage computer:cpu x14
execute store result score _rs2 alu run data get storage computer:cpu x5
data modify storage computer:cpu pc set value 444
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 396
return 1
