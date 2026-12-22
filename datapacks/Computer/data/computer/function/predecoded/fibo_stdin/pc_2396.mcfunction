# beq x13, x0, -344
execute store result score _rs1 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 2400
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 2052
return 1
