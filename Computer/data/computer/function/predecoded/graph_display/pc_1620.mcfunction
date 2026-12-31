# fsw f29, 352(x31)
data modify storage computer:alu a set from storage computer:cpu x31
data modify storage computer:alu b set value 352
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu f29
function computer:instruction/fast/fsw
data modify storage computer:cpu pc set value 1624
return 1
