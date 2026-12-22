# beq x28, x0, 64
execute store result score _rs1 alu run data get storage computer:cpu x28
data modify storage computer:cpu pc set value 788
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 848
return 1
