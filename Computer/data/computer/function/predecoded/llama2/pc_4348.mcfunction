# beq x23, x15, 268
execute store result score _rs1 alu run data get storage computer:cpu x23
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 4352
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4616
return 1
