# bgeu x13, x12, 100
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 11432
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 11528
return 1
