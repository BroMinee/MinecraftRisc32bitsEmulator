# blt x10, x0, 64
execute store result score _rs1 alu run data get storage computer:cpu x10
data modify storage computer:cpu pc set value 8980
execute if score _rs1 alu matches ..-1 run data modify storage computer:cpu pc set value 9040
return 1
