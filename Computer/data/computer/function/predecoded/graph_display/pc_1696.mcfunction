# beq x31, x0, 16
execute store result score _rs1 alu run data get storage computer:cpu x31
data modify storage computer:cpu pc set value 1700
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 1712
return 1
