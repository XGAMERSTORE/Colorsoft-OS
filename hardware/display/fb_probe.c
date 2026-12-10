/* Read-only Linux framebuffer capability probe; not an Android HAL. */
#include <fcntl.h>
#include <linux/fb.h>
#include <sys/ioctl.h>
#include <stdio.h>
#include <unistd.h>
int main(int argc, char **argv) {
 const char *path = argc > 1 ? argv[1] : "/dev/fb0";
 int fd = open(path, O_RDONLY);
 if (fd < 0) { perror(path); return 1; }
 struct fb_var_screeninfo v;
 struct fb_fix_screeninfo f;
 if (ioctl(fd, FBIOGET_VSCREENINFO, &v) < 0 ||
     ioctl(fd, FBIOGET_FSCREENINFO, &f) < 0) {
  perror("framebuffer ioctl"); close(fd); return 2;
 }
 printf("%.*s %ux%u bpp=%u stride=%u\n", 16, f.id, v.xres, v.yres, v.bits_per_pixel, f.line_length);
 close(fd); return 0;
}
