# Read float from RAM at _mem_word_addr.
# If a previous FSW left float_value in the cell, return it directly.
# Otherwise convert the int bits in _mem_word via int_bits_to_float.
# Called as macro with storage computer:cpu (needs _mem_word_addr, _mem_word set by read_word).
# Output: computer:alu result (float)

$execute if data storage computer:ram_$(_mem_word_addr) float_value run scoreboard players add flw_cache_hit stats 1
$execute if data storage computer:ram_$(_mem_word_addr) float_value run return run data modify storage computer:alu result set from storage computer:ram_$(_mem_word_addr) float_value

scoreboard players add flw_cache_miss stats 1
data modify storage computer:alu a set from storage computer:cpu _mem_word
function computer:alu/float/int_bits_to_float
