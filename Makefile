CC ?= cc
CFLAGS ?= -O2

FIRMWARE := quartus/software
HOST_TEST := build/host/test_temperature

.PHONY: all test clean

all: $(HOST_TEST)

$(HOST_TEST): tests/test_temperature.c $(FIRMWARE)/temperature.c $(FIRMWARE)/temperature.h $(FIRMWARE)/I2C.h
	mkdir -p "$(@D)"
	$(CC) $(CPPFLAGS) $(CFLAGS) -std=c99 -Wall -Wextra -Werror -pedantic -I$(FIRMWARE) $(filter %.c,$^) $(LDFLAGS) $(LDLIBS) -o "$@"

test: $(HOST_TEST)
	"$(HOST_TEST)"

clean:
	$(RM) -r build
