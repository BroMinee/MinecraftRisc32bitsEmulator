# beq x15, x12, 388
execute store result score _rs1 alu run data get storage computer:cpu x15
execute store result score _rs2 alu run data get storage computer:cpu x12
data modify storage computer:cpu pc set value 10972
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 11356
return 1
