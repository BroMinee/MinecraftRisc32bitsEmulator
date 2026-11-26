# Run do_cycle [_cycles_per_tick] times
scoreboard players operation _n_cycles Time = _cycles_per_tick Time
function computer:cycle/__internal/do_n_cycles_loop
