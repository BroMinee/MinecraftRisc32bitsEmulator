# beq x20, x30, -408
execute store result score _rs1 alu run data get storage computer:cpu x20
execute store result score _rs2 alu run data get storage computer:cpu x30
data modify storage computer:cpu pc set value 5552
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 5140
return 1
