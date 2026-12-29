# beq x14, x0, 24
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 4804
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 4824
return 1
