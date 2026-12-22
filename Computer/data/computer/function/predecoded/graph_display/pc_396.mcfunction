# beq x30, x0, 3868
execute store result score _rs1 alu run data get storage computer:cpu x30
data modify storage computer:cpu pc set value 400
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 4264
return 1
