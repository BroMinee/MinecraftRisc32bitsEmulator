# beq x17, x0, 244
execute store result score _rs1 alu run data get storage computer:cpu x17
data modify storage computer:cpu pc set value 4308
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 4548
return 1
