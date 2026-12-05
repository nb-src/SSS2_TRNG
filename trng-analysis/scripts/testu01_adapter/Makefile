# Builds the TestU01 adapter and link test against the project-local TestU01.
# Usage:  make -C scripts/testu01_adapter
TRNG_HOME    ?= $(abspath $(CURDIR)/../..)
TESTU01_HOME ?= $(TRNG_HOME)/suites/testu01/install

CC      = gcc
CFLAGS  = -O2 -Wall -I$(TESTU01_HOME)/include
# rpath embeds the library location, so the binaries run without LD_LIBRARY_PATH
LDFLAGS = -L$(TESTU01_HOME)/lib -Wl,-rpath,$(TESTU01_HOME)/lib
LDLIBS  = -ltestu01 -lprobdist -lmylib -lm

all: tu01_runner linktest

tu01_runner: tu01_runner.c
	$(CC) $(CFLAGS) -o $@ $< $(LDFLAGS) $(LDLIBS)

linktest: linktest.c
	$(CC) $(CFLAGS) -o $@ $< $(LDFLAGS) $(LDLIBS)

clean:
	rm -f tu01_runner linktest

.PHONY: all clean
