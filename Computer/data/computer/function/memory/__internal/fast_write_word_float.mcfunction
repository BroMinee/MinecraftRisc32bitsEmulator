# Write rs2_val (float) as float_value of the RAM cell at _mem_addr (aligned) and drop its stale int value
# Called as macro with storage computer:cpu (needs _mem_addr, rs2_val)
$data modify storage computer:ram_$(_mem_addr) float_value set from storage computer:cpu rs2_val
$data remove storage computer:ram_$(_mem_addr) value
