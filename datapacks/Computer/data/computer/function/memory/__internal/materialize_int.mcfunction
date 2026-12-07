# Convert float_value to int bits and store them in value.
# Called as macro with storage computer:cpu (needs _mem_word_addr)
# Precondition: ram_$addr has float_value and no value
# Post: ram_$addr has value, no float_value. computer:cpu _mem_word is value.

scoreboard players add int_load_from_float_cache stats 1

$data modify storage computer:alu a set from storage computer:ram_$(_mem_word_addr) float_value
function computer:alu/float/float_to_raw_int_bits

$data modify storage computer:ram_$(_mem_word_addr) value set from storage computer:alu result
$data remove storage computer:ram_$(_mem_word_addr) float_value

data modify storage computer:cpu _mem_word set from storage computer:alu result
