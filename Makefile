CC=gcc
CCOPTS=-Wall -Wextra
LIBS=
MAKESKEL=../../../bin/makeskeleton

SRCS=$(wildcard *.c)
OBJS=$(SRCS:.c=.o)
TARGET=rwspinlock

ZIPBASE=project-1
ZIP=$(ZIPBASE).zip

.PHONY: all clean pristine zip

all: rwspinlock

$(TARGET): rwspinlock.o
	$(CC) $(CCOPTS) -o $@ $^

%.o: %.c
	$(CC) $(CCOPTS) -c $<

rwspinlock.o: rwspinlock.c

rwspinlock_skel.c: rwspinlock.c
	$(MAKESKEL) $< $@
    
zip: rwspinlock_skel.c
	rm -rf $(ZIPBASE)
	mkdir $(ZIPBASE)
	cp rwspinlock_skel.c $(ZIPBASE)/rrsim.c
	zip -r $(ZIP) $(ZIPBASE)
	rm -rf $(ZIPBASE)

clean:
	rm -f $(OBJS) rwspinlock_skel.c
	rm -rf $(ZIPBASE)

pristine: clean
	rm -f $(TARGET)

