AS      = as
CC      = gcc
LD      = ld
CFLAGS  = -m32 -ffreestanding -fno-pie -fno-pic -O2 -Wall -Wextra
TARGET  = kiolos.elf

all: $(TARGET)

boot.o: boot.s
	$(AS) --32 boot.s -o boot.o

kernel.o: kernel.c
	$(CC) $(CFLAGS) -c kernel.c -o kernel.o

$(TARGET): boot.o kernel.o linker.ld
	$(LD) -m elf_i386 --no-pie -T linker.ld boot.o kernel.o -o $(TARGET)

clean:
	rm -f *.o $(TARGET)
