# beq x5, x0, 404
execute store result score _rs1 alu run data get storage computer:cpu x5
data modify storage computer:cpu pc set value 644
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 1044
return 1
