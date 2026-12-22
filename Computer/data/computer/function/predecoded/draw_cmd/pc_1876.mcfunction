# blt x15, x0, 256
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 1880
execute if score _rs1 alu matches ..-1 run data modify storage computer:cpu pc set value 2132
return 1
