# Read float from RAM at _mem_word_addr
# Fast path: read float_value directly if cached by a previous FSW
# Fallback: convert int bits via int_bits_to_float
# Called as macro with storage computer:cpu (needs _mem_word_addr, _mem_word already set by read_word)
# Output: computer:alu result (float)

$execute if data storage computer:ram_$(_mem_word_addr) float_value run scoreboard players add cache stats 1
$execute if data storage computer:ram_$(_mem_word_addr) float_value run return run data modify storage computer:alu result set from storage computer:ram_$(_mem_word_addr) float_value

# Fallback: _mem_word already contains the int bits (set by compute_addr -> read_word)
scoreboard players add miss stats 1
data modify storage computer:alu a set from storage computer:cpu _mem_word
function computer:alu/float/int_bits_to_float
