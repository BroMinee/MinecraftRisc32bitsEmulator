# beq x12, x14, 68
execute store result score _rs1 alu run data get storage computer:cpu x12
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 5156
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 5220
return 1
