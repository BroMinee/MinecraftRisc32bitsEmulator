# Run [_cycles_per_tick] instructions (by pre-decoded blocks when possible)
scoreboard players operation _n_cycles Time = _cycles_per_tick Time
function computer:cycle/__internal/do_n_cycles_loop
