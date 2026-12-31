# Write 0 to the RAM cell at _mem_word_addr, with its float_value 0.0f as memory/__internal/write_word does
# Called as macro with storage computer:cpu (needs _mem_word_addr)
$data modify storage computer:ram_$(_mem_word_addr) value set value 0
$data modify storage computer:ram_$(_mem_word_addr) float_value set value 0.0f
