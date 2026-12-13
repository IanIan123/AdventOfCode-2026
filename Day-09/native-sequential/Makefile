CC := clang
CFLAGS := -O3 -march=native -std=c11 -Wall -Wextra

.PHONY: all run asm clean

all: day09-native

day09-native: main.c
	$(CC) $(CFLAGS) main.c -o day09-native

run: day09-native
	./day09-native

asm: main.c
	$(CC) $(CFLAGS) -S main.c -o day09-native.s

clean:
	rm -f day09-native day09-native.s
