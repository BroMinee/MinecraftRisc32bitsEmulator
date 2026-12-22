# beq x12, x15, -68
execute store result score _rs1 alu run data get storage computer:cpu x12
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 1940
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 1868
return 1
