# beq x29, x0, 2388
execute store result score _rs1 alu run data get storage computer:cpu x29
data modify storage computer:cpu pc set value 1736
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 4120
return 1
