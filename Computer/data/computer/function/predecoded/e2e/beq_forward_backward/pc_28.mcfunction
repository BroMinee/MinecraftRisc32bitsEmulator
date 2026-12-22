# beq x2, x3, 8
execute store result score _rs1 alu run data get storage computer:cpu x2
execute store result score _rs2 alu run data get storage computer:cpu x3
data modify storage computer:cpu pc set value 32
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 36
return 1
