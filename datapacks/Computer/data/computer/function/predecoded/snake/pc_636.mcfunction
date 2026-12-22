# beq x26, x24, 1328
execute store result score _rs1 alu run data get storage computer:cpu x26
execute store result score _rs2 alu run data get storage computer:cpu x24
data modify storage computer:cpu pc set value 640
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 1964
return 1
