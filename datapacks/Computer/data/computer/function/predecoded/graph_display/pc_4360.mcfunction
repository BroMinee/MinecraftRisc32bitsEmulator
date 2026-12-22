# beq x5, x14, 112
execute store result score _rs1 alu run data get storage computer:cpu x5
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 4364
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4472
return 1
