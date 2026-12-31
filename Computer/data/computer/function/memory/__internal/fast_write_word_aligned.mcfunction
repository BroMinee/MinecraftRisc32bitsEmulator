# Write _mem_word (not 0) to the RAM cell at _mem_word_addr and drop its stale float_value
# Called as macro with storage computer:cpu (needs _mem_word_addr, _mem_word)
$data modify storage computer:ram_$(_mem_word_addr) value set from storage computer:cpu _mem_word
$data remove storage computer:ram_$(_mem_word_addr) float_value
