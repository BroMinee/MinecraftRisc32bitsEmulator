# beq x13, x0, 388
execute store result score _rs1 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 248
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 632
return 1
