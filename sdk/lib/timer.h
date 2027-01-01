#ifndef TIMER_H
#define TIMER_H

#include <stdint.h>

#define TIMER_CYCLES_ADDRESS 0x0FFE0300
#define TIMER_TIME_ADDRESS   0x0FFE0304

#define SECONDS_PER_DAY 86400

// Cycles executed since startup
uint32_t get_cycles(void);
// Real time of day in seconds (0 to 86399), one second resolution
int32_t get_time_of_day(void);

// Stopwatch: counts cycles and real seconds from stopwatch_start
typedef struct {
    uint32_t cycles;
    int32_t seconds;
} stopwatch_t;

void stopwatch_start(stopwatch_t *sw);
// Cycles since stopwatch_start
uint32_t stopwatch_cycles(const stopwatch_t *sw);
// Real seconds since stopwatch_start (midnight handled)
int32_t stopwatch_seconds(const stopwatch_t *sw);
// Real seconds since stopwatch_start or the previous lap, then restarts the stopwatch
// from the same reading (no time lost between two laps)
int32_t stopwatch_lap(stopwatch_t *sw);

#endif
