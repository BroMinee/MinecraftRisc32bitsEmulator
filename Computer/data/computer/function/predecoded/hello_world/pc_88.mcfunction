# beq x15, x7, 340
execute store result score _rs1 alu run data get storage computer:cpu x15
execute store result score _rs2 alu run data get storage computer:cpu x7
data modify storage computer:cpu pc set value 92
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 428
return 1
