# bgeu x21, x24, -504
data modify storage computer:cpu rs1_val set from storage computer:cpu x21
data modify storage computer:cpu rs2_val set from storage computer:cpu x24
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 10764
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 10256
return 1
