# beq x13, x17, 108
execute store result score _rs1 alu run data get storage computer:cpu x13
execute store result score _rs2 alu run data get storage computer:cpu x17
data modify storage computer:cpu pc set value 11664
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 11768
return 1
