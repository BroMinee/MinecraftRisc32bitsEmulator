# beq x15, x0, 24
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 11788
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 11808
return 1
