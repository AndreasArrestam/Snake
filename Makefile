CFLAGS  := $(shell sdl2-config --cflags) -Wall -Wextra
LDFLAGS := $(shell sdl2-config --libs)

exec: main.o
	cc main.o -o exec $(LDFLAGS)

main.o: main.c
	cc $(CFLAGS) -c main.c -o main.o

clean:
	rm -f main.o exec