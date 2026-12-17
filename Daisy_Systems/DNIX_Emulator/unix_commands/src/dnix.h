/* dnix.h: the DNIX calls used here. The words of ../DNIX_CALLS.md count from the last argument: word 0 is the last one pushed. */
#define DONE 2
#define CALL extern unsigned __far __pascal

#pragma pack(1)
struct status {				/* GIO_GET_STATUS, GIO_GET_PORT_STATUS */
	unsigned type, mode;
	char a[2];
	unsigned long number;		/* the file's, if it was asked for by port; 0 if by name */
	unsigned protection, user, group;
	char b[6];
	long size;
	char c[4];
	long time[3];
	char d[16];
};
struct find {				/* FILE_FIND */
	unsigned number;
	unsigned char length;
	char name[19];
};
#pragma pack()

CALL GIO_OPEN(char __far *name, int len, void __far *rec, int mode, int __far *port);
CALL GIO_CREATE(char __far *name, int len, void __far *rec, int mode, int __far *port);
CALL GIO_CLOSE(int port);
CALL GIO_DELETE(char __far *name, int len);
CALL GIO_READ(int port, char __far *buf, unsigned n, unsigned __far *got);
CALL GIO_WRITE(int port, char __far *buf, unsigned n, unsigned __far *done);
CALL GIO_TRUNCATE(int port);
CALL GIO_SET_POSITION(int port, int from, long off);
CALL GIO_GET_POSITION(int port, long __far *at);
CALL GIO_GET_STATUS(char __far *name, int len, struct status __far *s, int room);
CALL GIO_GET_PORT_STATUS(int port, struct status __far *s, int room);
CALL FILE_INITIATE(void __far *object);
CALL FILE_TERMINATE(void __far *object);
CALL FILE_FIND(void __far *object, void __far *desc, void __far *buf, unsigned __far *n, int how);
CALL UTL_BUILD_FILE_DSC(char __far *name, int len, void __far *desc);
CALL SYS_CREATE_SEGMENT(void __far *p, long size, int zero);
CALL SYS_DELETE_SEGMENT_DWORD(void __far *p);
CALL SYS_READ_TIME(int format, void __far *buf);
CALL PRM_TERMINATE(int code, void __far *handed);
CALL PRM_GET_PARAMETER_OBJECT(void __far *p);
