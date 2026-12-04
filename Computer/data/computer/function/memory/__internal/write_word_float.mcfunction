# Write _mem_word (int) and _mem_float_val (float) to RAM at _mem_word_addr
# Called as macro with storage computer:cpu (needs _mem_word_addr, _mem_word, _mem_float_val)
$data modify storage computer:ram_$(_mem_word_addr) value set from storage computer:cpu _mem_word
$data modify storage computer:ram_$(_mem_word_addr) float_value set from storage computer:cpu _mem_float_val
