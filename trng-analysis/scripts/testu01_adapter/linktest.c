/*
 * linktest.c - verifies that the locally installed TestU01 library can be
 * compiled against and linked, and measures how many 32-bit words the
 * SmallCrush battery consumes (so we know how large an input file must be).
 *
 * The generator is a plain xorshift32 used ONLY for this installation check.
 */
#include <stdio.h>
#include "unif01.h"
#include "bbattery.h"

static unsigned int state = 2463534242u;
static unsigned long long calls = 0;

static unsigned int xorshift32(void)
{
    state ^= state << 13;
    state ^= state >> 17;
    state ^= state << 5;
    calls++;
    return state;
}

int main(void)
{
    unif01_Gen *gen = unif01_CreateExternGenBits("xorshift32 (link test)", xorshift32);
    bbattery_SmallCrush(gen);
    unif01_DeleteExternGenBits(gen);
    printf("\nLINKTEST: SmallCrush consumed %llu 32-bit words (= %llu bytes)\n",
           calls, calls * 4ULL);
    return 0;
}
