# fsw f8, 0(x26)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x26
data modify storage computer:cpu rs2_val set from storage computer:cpu f8
function computer:instruction/fast/fsw
data modify storage computer:cpu pc set value 1936
return 1
