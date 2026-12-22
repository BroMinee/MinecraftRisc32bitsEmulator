# beq x15, x0, 20
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 6268
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 6284
return 1
