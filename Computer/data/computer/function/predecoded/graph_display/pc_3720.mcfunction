# fdiv.s f22, f29, f5
data modify storage computer:cpu rs1_val set from storage computer:cpu f29
data modify storage computer:cpu rs2_val set from storage computer:cpu f5
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f22 set from storage computer:alu result
data modify storage computer:cpu pc set value 3724
return 1
