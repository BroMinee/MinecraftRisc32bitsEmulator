# beq x14, x0, 984
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 4480
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 5460
return 1
