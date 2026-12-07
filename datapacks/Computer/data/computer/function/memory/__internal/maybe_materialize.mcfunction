# If ram_$addr has float_value but no value (cell written by FSW only),
# call materialize_int to build value from float_value.
# Called as macro with storage computer:cpu (needs _mem_word_addr).

$execute if data storage computer:ram_$(_mem_word_addr) float_value unless data storage computer:ram_$(_mem_word_addr) value run function computer:memory/__internal/materialize_int with storage computer:cpu
