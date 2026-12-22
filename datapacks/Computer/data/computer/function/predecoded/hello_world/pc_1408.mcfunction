# beq x6, x22, 524
execute store result score _rs1 alu run data get storage computer:cpu x6
execute store result score _rs2 alu run data get storage computer:cpu x22
data modify storage computer:cpu pc set value 1412
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 1932
return 1
