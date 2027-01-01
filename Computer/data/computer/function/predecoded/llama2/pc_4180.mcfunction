# beq x23, x0, -840
execute store result score _rs1 alu run data get storage computer:cpu x23
data modify storage computer:cpu pc set value 4184
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 3340
return 1
