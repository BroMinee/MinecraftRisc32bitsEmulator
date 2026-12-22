# beq x26, x23, 428
execute store result score _rs1 alu run data get storage computer:cpu x26
execute store result score _rs2 alu run data get storage computer:cpu x23
data modify storage computer:cpu pc set value 648
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 1072
return 1
