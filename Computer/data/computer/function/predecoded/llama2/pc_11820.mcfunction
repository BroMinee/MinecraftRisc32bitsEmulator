# beq x15, x0, 28
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 11824
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 11848
return 1
