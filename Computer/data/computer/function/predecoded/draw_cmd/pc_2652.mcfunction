# beq x22, x0, 672
execute store result score _rs1 alu run data get storage computer:cpu x22
data modify storage computer:cpu pc set value 2656
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 3324
return 1
