# beq x9, x8, -24
execute store result score _rs1 alu run data get storage computer:cpu x9
execute store result score _rs2 alu run data get storage computer:cpu x8
data modify storage computer:cpu pc set value 4788
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4760
return 1
