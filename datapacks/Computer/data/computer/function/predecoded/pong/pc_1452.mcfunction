# beq x8, x0, -600
execute store result score _rs1 alu run data get storage computer:cpu x8
data modify storage computer:cpu pc set value 1456
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 852
return 1
