# beq x17, x24, 8
execute store result score _rs1 alu run data get storage computer:cpu x17
execute store result score _rs2 alu run data get storage computer:cpu x24
data modify storage computer:cpu pc set value 5548
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 5552
return 1
