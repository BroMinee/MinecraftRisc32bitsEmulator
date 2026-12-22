#include <stdint.h>
#include "lib/display.h"

#define MAX_ITER 10
#define STEP (2.8f / 64.0f)

// Draw (px, py) and its mirror below the real axis (the set is symmetric)
static void put_mirrored(int px, int py, uint16_t r, uint16_t g, uint16_t b)
{
  int mirror_y = SCREEN_HEIGHT - 1 - py;
  write_pixel((uint16_t)px, (uint16_t)py, 255, r, g, b);
  if (py != mirror_y)
    write_pixel((uint16_t)px, (uint16_t)mirror_y, 255, r, g, b);
}

static void draw_mandelbrot(void)
{
  int half = SCREEN_HEIGHT / 2;

  for (int py = 0; py <= half; py++)
  {
    float c_im = -1.4f + (float)py * STEP;

    for (int px = 0; px < SCREEN_WIDTH; px++)
    {
      float c_re = -2.0f + (float)px * STEP;

      // Main cardioid and period-2 bulb are inside the set: skip the iterations
      float q = (c_re - 0.25f) * (c_re - 0.25f) + c_im * c_im;
      float p2x = c_re + 1.0f;
      if (q * (q + (c_re - 0.25f)) < 0.25f * c_im * c_im
          || p2x * p2x + c_im * c_im < 0.0625f)
      {
        put_mirrored(px, py, 0, 0, 0);
        continue;
      }

      float z_re = 0.0f;
      float z_im = 0.0f;
      int iter = 0;

      while (iter < MAX_ITER)
      {
        float z_re2 = z_re * z_re;
        float z_im2 = z_im * z_im;
        if (z_re2 + z_im2 > 4.0f)
          break;
        float new_re = z_re2 - z_im2 + c_re;
        z_im = 2.0f * z_re * z_im + c_im;
        z_re = new_re;
        iter++;
      }

      if (iter == MAX_ITER)
      {
        put_mirrored(px, py, 0, 0, 0);
      }
      else
      {
        uint16_t b = (uint16_t)(iter * 32);
        put_mirrored(px, py,
                     (uint16_t)((iter * 8) & 0xFF),
                     (uint16_t)((iter * 16) & 0xFF),
                     b > 255 ? 255 : b);
      }
    }
  }
}

int main(void)
{
  init_display();
  draw_mandelbrot();
  flush_display();
  close_display();
  return 0;
}
