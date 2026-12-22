# beq x10, x15, 544
execute store result score _rs1 alu run data get storage computer:cpu x10
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 828
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 1368
return 1
