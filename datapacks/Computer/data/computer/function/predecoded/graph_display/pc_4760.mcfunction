# beq x14, x17, 508
execute store result score _rs1 alu run data get storage computer:cpu x14
execute store result score _rs2 alu run data get storage computer:cpu x17
data modify storage computer:cpu pc set value 4764
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 5268
return 1
