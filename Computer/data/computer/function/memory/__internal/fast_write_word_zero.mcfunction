# Write 0 to the RAM cell at _mem_addr (aligned), with its float_value 0.0f as memory/__internal/write_word does
# Called as macro with storage computer:cpu (needs _mem_addr)
$data modify storage computer:ram_$(_mem_addr) value set value 0
$data modify storage computer:ram_$(_mem_addr) float_value set value 0.0f
