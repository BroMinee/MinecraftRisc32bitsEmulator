# bgeu x23, x14, 16
data modify storage computer:cpu rs1_val set from storage computer:cpu x23
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 7920
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 7932
return 1
