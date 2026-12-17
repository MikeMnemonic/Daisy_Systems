/* doprnt.c: what printf does with its format. V7 has it in PDP-11 assembler (libc/stdio/doprnt.s); no floating point here. */
#include <stdio.h>

static char *number(v, base, end)
unsigned long v;
char *end;
{
	*--end = 0;
	do
		*--end = "0123456789abcdef"[(int)(v % base)];
	while (v /= base);
	return(end);
}

_doprnt(fmt, args, iop)
register char *fmt;
int *args;
FILE *iop;
{
	char buf[14], *s;
	int c, left, zero, width, prec, islong, neg, n;
	unsigned long v;
	int strlen();

	for (; c = *fmt++; ) {
		if (c != '%') {
			putc(c, iop);
			continue;
		}
		left = zero = width = islong = neg = 0;
		prec = -1;
		c = *fmt++;
		if (c == '-') {
			left++;
			c = *fmt++;
		}
		if (c == '0')
			zero++;
		if (c == '*') {
			width = *args++;
			c = *fmt++;
		} else for (; c >= '0' && c <= '9'; c = *fmt++)
			width = width*10 + c - '0';
		if (c == '.') {
			prec = 0;
			c = *fmt++;
			if (c == '*') {
				prec = *args++;
				c = *fmt++;
			} else for (; c >= '0' && c <= '9'; c = *fmt++)
				prec = prec*10 + c - '0';
		}
		if (c == 'l') {
			islong++;
			c = *fmt++;
		}
		if (c == 'D' || c == 'O' || c == 'X' || c == 'U') {
			islong++;
			c += 'a' - 'A';
		}
		switch (c) {
		case 'd': case 'u': case 'o': case 'x':
			if (islong) {
				v = *(unsigned long *)args;
				args += 2;
			} else if (c == 'd')
				v = (long)*args++;
			else
				v = (unsigned)*args++;
			if (c == 'd' && (long)v < 0) {
				neg++;
				v = -v;
			}
			s = number(v, c == 'o' ? 8 : c == 'x' ? 16 : 10, buf + sizeof buf);
			if (neg && !zero)
				*--s = '-';
			n = strlen(s);
			break;
		case 'c':
			buf[0] = *args++;
			s = buf;
			n = 1;
			zero = 0;
			break;
		case 's':
			s = (char *)*args++;
			if (s == 0)
				s = "(null)";
			for (n = 0; s[n] && n != prec; n++)
				;
			break;
		case 0:
			return;
		default:
			putc(c, iop);
			continue;
		}
		width -= n;
		if (neg && zero) {
			putc('-', iop);
			width--;
		}
		if (!left)
			for (; width > 0; width--)
				putc(zero ? '0' : ' ', iop);
		while (--n >= 0)
			putc(*s++, iop);
		for (; width > 0; width--)
			putc(' ', iop);
	}
}
