# blt x12, x0, 1152
execute store result score _rs1 alu run data get storage computer:cpu x12
data modify storage computer:cpu pc set value 972
execute if score _rs1 alu matches ..-1 run data modify storage computer:cpu pc set value 2120
return 1
