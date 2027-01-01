# beq x14, x0, -216
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 10464
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 10244
return 1
