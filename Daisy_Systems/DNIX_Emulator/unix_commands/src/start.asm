; start.asm: the start of a program, its heap and stack, and 32-bit multiplication and division, which the compiler calls.
; build.py adds the stubs of the DNIX calls.
segment _NULL public align=16 class=BEGDATA use16
 times 80h db 0         ; DNIX keeps the shared libraries' flags in the stack segment's first 80h bytes
segment STACK stack align=16 class=STACK use16
 global _heap, _heap_end
_heap: resb HEAP        ; above all other data: V7's malloc needs that
_heap_end:
 resb STACKSIZE
group DGROUP _NULL STACK

segment _TEXT public align=1 class=CODE use16
 extern _cstart
 global _small_code_, __U4M, __I4M, __U4D, __I4D
_small_code_ equ 0

..start:                ; DS and SS are the data segment already
 cld
 call _cstart           ; does not return

__U4M:                  ; DX:AX = DX:AX * CX:BX
__I4M:
 push si
 push di
 mov si, ax
 mov di, dx
 mov ax, cx
 mul si
 mov cx, ax
 mov ax, di
 mul bx
 add cx, ax
 mov ax, si
 mul bx
 add dx, cx
 pop di
 pop si
 ret

__U4D:                  ; DX:AX / CX:BX: the quotient in DX:AX, the remainder in CX:BX
 or cx, cx
 jnz .long
 mov cx, ax
 mov ax, dx
 xor dx, dx
 div bx
 xchg ax, cx
 div bx
 mov bx, dx
 mov dx, cx
 xor cx, cx
 ret
.long:
 push si
 push di
 push bp
 xor si, si
 xor di, di
 mov bp, 32
.bit:
 shl ax, 1
 rcl dx, 1
 rcl di, 1
 rcl si, 1
 jc .take
 cmp si, cx
 ja .take
 jb .next
 cmp di, bx
 jb .next
.take:
 sub di, bx
 sbb si, cx
 inc ax
.next:
 dec bp
 jnz .bit
 mov cx, si
 mov bx, di
 pop bp
 pop di
 pop si
 ret

__I4D:                  ; the same with signs; the remainder has the dividend's
 push si
 xor si, si
 or dx, dx
 jns .divisor
 neg dx
 neg ax
 sbb dx, 0
 mov si, 3
.divisor:
 or cx, cx
 jns .divide
 neg cx
 neg bx
 sbb cx, 0
 xor si, 1
.divide:
 call __U4D
 test si, 2
 jz .quotient
 neg cx
 neg bx
 sbb cx, 0
.quotient:
 test si, 1
 jz .done
 neg dx
 neg ax
 sbb dx, 0
.done:
 pop si
 ret
