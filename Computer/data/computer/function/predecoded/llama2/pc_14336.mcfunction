# blt x10, x0, 64
execute store result score _rs1 alu run data get storage computer:cpu x10
data modify storage computer:cpu pc set value 14340
execute if score _rs1 alu matches ..-1 run data modify storage computer:cpu pc set value 14400
return 1
