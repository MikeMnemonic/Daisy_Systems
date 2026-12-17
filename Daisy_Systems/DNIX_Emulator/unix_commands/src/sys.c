/* sys.c: the Unix calls that V7's C library and commands make, done with DNIX's calls. */
#include <sys/types.h>
#include <sys/stat.h>
#include <sys/dir.h>
#include <sys/timeb.h>
#include "dnix.h"

#define ENOENT 2
#define EIO 5
#define EBADF 9
#define EACCES 13
#define ESPIPE 29
#define NOFILE 40
#define NL '\n'				/* the build makes it 0D, DNIX's end of line */

int errno;
char **environ;
extern char heap[], heap_end[];			/* in start.asm, above all other data: V7's malloc needs that */
static char *brk_ = heap;

static struct find __far *dir[NOFILE];	/* the names in a folder that is open */
static unsigned dirn[NOFILE], dirat[NOFILE];

static int fail(unsigned r)
{
	switch (r) {
	case 0xFEEE: case 0xFEF4: case 0xFEDF: case 0xFEDD: errno = ENOENT; break;
	case 0xFED5: errno = EBADF; break;
	case 0xFEEA: case 0xFEEF: errno = EACCES; break;
	default: errno = EIO;
	}
	return -1;
}

int strlen(char *);

char *sbrk(unsigned n)
{
	char *p = brk_;
	if (n > heap_end - brk_)
		return (char *)-1;
	brk_ += n;
	return p;
}

/* Keep the names in a folder: V7's programs read a folder as a file of struct direct. */
static int readnames(char *name, int fd)
{
	char path[100];
	char __far *object, __far *desc;
	unsigned r;
	int n = strlen(name), i;

	if (n > 96)
		return fail(0xFEDF);
	for (i = 0; i < n; i++)
		path[i] = name[i];
	path[n++] = '/';
	path[n++] = '*';
	if ((r = FILE_INITIATE(&object)) != DONE)
		return fail(r);
	if ((r = UTL_BUILD_FILE_DSC(path, n, &desc)) == DONE) {
		if ((r = SYS_CREATE_SEGMENT(&dir[fd], 0x10000L, 0)) == DONE) {
			dirn[fd] = 0xFFF0 / sizeof(struct find);
			r = FILE_FIND(object, desc, dir[fd], &dirn[fd], 0xFF);
			dirat[fd] = 0;
			if (r == 0xFEDB) {		/* none */
				dirn[fd] = 0;
				r = DONE;
			}
		}
		SYS_DELETE_SEGMENT_DWORD(desc);
	}
	FILE_TERMINATE(object);
	return r == DONE ? 0 : fail(r);
}

int open(char *name, int how)
{
	struct status s;
	int fd;
	unsigned r;

	if ((r = GIO_OPEN(name, strlen(name), 0L, how + 1, &fd)) != DONE)
		return fail(r);
	if (fd < NOFILE) {
		dir[fd] = 0;
		if (GIO_GET_PORT_STATUS(fd, &s, sizeof s) == DONE && s.type == 1 && (how != 0 || readnames(name, fd) < 0)) {
			GIO_CLOSE(fd);
			errno = EACCES;
			return -1;
		}
	}
	return fd;
}

int creat(char *name, int mode)
{
	int fd;
	unsigned r = GIO_CREATE(name, strlen(name), 0L, 2, &fd);

	if (r == DONE)
		return fd;
	if ((fd = open(name, 1)) < 0)
		return fail(r);
	GIO_TRUNCATE(fd);
	return fd;
}

int close(int fd)
{
	if (fd < NOFILE && dir[fd]) {
		SYS_DELETE_SEGMENT_DWORD(dir[fd]);
		dir[fd] = 0;
	}
	return GIO_CLOSE(fd) == DONE ? 0 : fail(0xFED5);
}

int read(int fd, char *buf, unsigned n)
{
	unsigned got = 0, r, i;

	if (fd >= 0 && fd < NOFILE && dir[fd]) {
		static struct direct d;
		static int left[NOFILE];		/* bytes of the current entry still to give */
		for (; got < n; got++) {
			struct find __far *f;
			if (!left[fd]) {
				if (dirat[fd] == dirn[fd])
					break;
				dirat[fd]++;
				left[fd] = sizeof d;
			}
			f = &dir[fd][dirat[fd] - 1];
			d.d_ino = f->number + 1;
			for (i = 0; i < DIRSIZ; i++)
				d.d_name[i] = i < (f->length & 0x7f) ? f->name[i] : 0;
			buf[got] = ((char *)&d)[sizeof d - left[fd]--];
		}
		return got;
	}
	r = GIO_READ(fd, buf, n, &got);
	return r == DONE || r == 0xFEF2 ? got : fail(r);
}

int write(int fd, char *buf, unsigned n)
{
	unsigned done = 0, r;

	if (!n)
		return 0;
	r = GIO_WRITE(fd, buf, n, &done);
	return r == DONE ? done : fail(r);
}

long lseek(int fd, long off, int from)
{
	static int whence[] = { 0, 2, 1 }, back[] = { 0, 3, 1 };
	long at = 0;
	int w = off < 0 ? back[from] : whence[from];
	unsigned r = GIO_SET_POSITION(fd, w, off < 0 ? -off : off);

	if (r != DONE) {
		fail(r);
		if (errno != EBADF)
			errno = ESPIPE;		/* tail looks for it */
		return -1;
	}
	GIO_GET_POSITION(fd, &at);
	return at;
}

/* DNIX's status record as V7's. Only an open file's has the file's number; without one, every answer gets a new number, so that no two
   files look the same. */
static int mode3(unsigned p)
{
	return (p & 8 ? 4 : 0) | (p & 4 ? 2 : 0) | (p & 2 ? 1 : 0);
}

static int unixstat(struct status *s, struct stat *st)
{
	static unsigned number = 1;

	st->st_dev = s->number ? (int)(s->number >> 16) : -1;
	st->st_ino = s->number ? (unsigned)s->number : number++;
	st->st_mode = s->type == 0 ? S_IFREG : s->type == 1 ? S_IFDIR : s->type == 6 ? 0 : S_IFCHR;
	st->st_mode |= mode3(s->protection >> 8) << 6 | mode3(s->protection >> 4) << 3 | mode3(s->protection);
	st->st_nlink = 1;
	st->st_uid = s->user;
	st->st_gid = s->group;
	st->st_rdev = 0;
	st->st_size = s->size;
	st->st_atime = s->time[0];
	st->st_mtime = s->time[1];
	st->st_ctime = s->time[2];
	return 0;
}

int stat(char *name, struct stat *st)
{
	struct status s;
	unsigned r = GIO_GET_STATUS(name, strlen(name), &s, sizeof s);

	return r == DONE ? unixstat(&s, st) : fail(r);
}

int fstat(int fd, struct stat *st)
{
	struct status s;
	unsigned r = GIO_GET_PORT_STATUS(fd, &s, sizeof s);

	return r == DONE ? unixstat(&s, st) : fail(r);
}

int isatty(int fd)
{
	struct stat st;

	return fstat(fd, &st) == 0 && (st.st_mode & S_IFMT) == S_IFCHR;
}

long time(long *t)
{
	long now;

	SYS_READ_TIME(2, &now);
	if (t)
		*t = now;
	return now;
}

/* Minutes west of Greenwich: what DNIX's clock shows as text against its seconds since 1970. */
int ftime(struct timeb *t)
{
	char s[18];
	int here, there;

	time(&t->time);
	SYS_READ_TIME(0, s);
	here = (s[12] - '0') * 600 + (s[13] - '0') * 60 + (s[15] - '0') * 10 + s[16] - '0';
	there = t->time / 60 % 1440;
	here = there - here;
	if (here > 720)
		here -= 1440;
	if (here < -840)
		here += 1440;
	t->timezone = here;
	t->millitm = t->dstflag = 0;
	return 0;
}

int unlink(char *name)
{
	unsigned r = GIO_DELETE(name, strlen(name));

	return r == DONE ? 0 : fail(r);
}

/* Signals are never sent here: programs run one after the other, and Ctrl+C does nothing. */
int signal(int sig, int (*f)())
{
	return 0;
}

void _exit(int code)
{
	PRM_TERMINATE(code, 0L);
}

void exit(int code)
{
	_cleanup();
	_exit(code);
}

void abort(void)
{
	_exit(1);
}

/* The start: DNIX gives three counts (arguments, variables, arguments as typed) and the strings one after the other. */
void cstart(void)
{
	int __far *p;
	char __far *s;
	char **argv, **v;
	int argc, n;

	PRM_GET_PARAMETER_OBJECT(&p);
	argc = p[0];
	n = argc + p[1];
	s = (char __far *)(p + 3);
	v = argv = (char **)sbrk((n + 2) * sizeof *argv);
	for (; n >= 0; n--) {
		if (v == argv + argc) {
			*v++ = 0;
			environ = v;
		}
		if (!n)
			break;
		*v++ = brk_;
		do {
			if (sbrk(1) == (char *)-1) {
				write(2, "arguments too long\n", 19);
				_exit(1);
			}
		} while ((brk_[-1] = *s++) != 0);
	}
	*v = 0;
	if ((int)brk_ & 1)
		sbrk(1);
	exit(main(argc, argv, environ));
}
