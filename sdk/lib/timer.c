#include "timer.h"

#ifdef LOCAL
#include <time.h>
#endif

uint32_t get_cycles(void) {
#ifdef LOCAL
    return (uint32_t)clock();
#else
    return *(volatile uint32_t *)TIMER_CYCLES_ADDRESS;
#endif
}

int32_t get_time_of_day(void) {
#ifdef LOCAL
    return (int32_t)(time(NULL) % SECONDS_PER_DAY);
#else
    return *(volatile int32_t *)TIMER_TIME_ADDRESS;
#endif
}

static int32_t seconds_between(int32_t from, int32_t to) {
    int32_t seconds = to - from;
    if (seconds < 0) seconds += SECONDS_PER_DAY;
    return seconds;
}

void stopwatch_start(stopwatch_t *sw) {
    sw->cycles = get_cycles();
    sw->seconds = get_time_of_day();
}

uint32_t stopwatch_cycles(const stopwatch_t *sw) {
    return get_cycles() - sw->cycles;
}

int32_t stopwatch_seconds(const stopwatch_t *sw) {
    return seconds_between(sw->seconds, get_time_of_day());
}

int32_t stopwatch_lap(stopwatch_t *sw) {
    int32_t now = get_time_of_day();
    int32_t seconds = seconds_between(sw->seconds, now);
    sw->seconds = now;
    sw->cycles = get_cycles();
    return seconds;
}
