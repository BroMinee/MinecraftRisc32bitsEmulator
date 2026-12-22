# beq x5, x28, 432
execute store result score _rs1 alu run data get storage computer:cpu x5
execute store result score _rs2 alu run data get storage computer:cpu x28
data modify storage computer:cpu pc set value 332
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 760
return 1
