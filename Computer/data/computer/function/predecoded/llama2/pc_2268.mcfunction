# fsw f2, 0(x26)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x26
data modify storage computer:cpu rs2_val set from storage computer:cpu f2
function computer:instruction/fast/fsw
data modify storage computer:cpu pc set value 2272
return 1
