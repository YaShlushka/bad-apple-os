bits 32

section .text:
align 8
mb_start:
	dd 0xE85250D6              ; магическое число (multiboot2)
	dd 0x00000000              ; architecture (0 = i386)
	dd mb2_end - mb2_start     ; длина заголовка
	dd 0x100000000 - (0xE85250D6 + 0x00000000 + (mb2_end - mb2_start)) ; checksum = -(magic + arch + length)

	align 8
fb_tag_start:
	dw 5        ; тип тега (5 - запрос фреймбуфера)
	dw 0        ; флаг (0 - require, 1 - optional)
	dd fb_tag_end - fb_tag_start       ; размер тега
	dd 1920     ; ширина монитора
	dd 1080      ; высота монитора
	dd 32       ; bpp (32 бита для rgba)
fb_tag_end:

	align 8
end_tag_start:
	dw 0 ; тип тега (0 - завершающий)
	dw 0 ; флаг (0 - require)
	dd end_tag_end - end_tag_start
end_tag_end:
mb_end:

global start
extern KernelMain

start:
	cli ; отключение аппаратных прерываний
	mov esp, stack_end
	call KernelMain
	hlt

section .bss:
stack_start:
	resb 16384
stack_end:
