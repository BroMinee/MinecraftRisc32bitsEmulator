# Write _mem_float_val (float) to RAM at _mem_word_addr. Remove the stale int value.
# Called as macro with storage computer:cpu (needs _mem_word_addr, _mem_float_val).
# FSW does not store int bits anymore. A later LW/LH/LB/SB/SH rebuilds them via materialize_int.
$data modify storage computer:ram_$(_mem_word_addr) float_value set from storage computer:cpu _mem_float_val
$data remove storage computer:ram_$(_mem_word_addr) value
