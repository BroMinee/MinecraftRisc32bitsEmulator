# beq x27, x0, 468
execute store result score _rs1 alu run data get storage computer:cpu x27
data modify storage computer:cpu pc set value 10724
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 11188
return 1
