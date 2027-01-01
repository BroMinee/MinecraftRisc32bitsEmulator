# beq x13, x15, 8
execute store result score _rs1 alu run data get storage computer:cpu x13
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 7928
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 7932
return 1
