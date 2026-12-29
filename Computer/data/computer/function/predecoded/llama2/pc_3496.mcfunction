# beq x15, x29, -840
execute store result score _rs1 alu run data get storage computer:cpu x15
execute store result score _rs2 alu run data get storage computer:cpu x29
data modify storage computer:cpu pc set value 3500
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 2656
return 1
