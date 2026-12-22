# beq x6, x0, 1356
execute store result score _rs1 alu run data get storage computer:cpu x6
data modify storage computer:cpu pc set value 3320
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 4672
return 1
