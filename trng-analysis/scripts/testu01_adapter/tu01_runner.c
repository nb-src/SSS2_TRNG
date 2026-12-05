/*
 * tu01_runner.c - adapter that applies a TestU01 battery to a packed binary
 * file (8 bits per byte), as produced by our RNGs.

 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "unif01.h"
#include "ufile.h"
#include "bbattery.h"
#include "swrite.h"

static void usage(const char *prog)
{
    fprintf(stderr,
            "Usage:\n"
            "  %s rabbit|alphabit|blockalphabit <file> <nbits>\n"
            "  %s smallcrush <file>\n", prog, prog);
}

static void print_pvalues(const char *battery)
{
    int i;
    printf("\nTU01_BATTERY\t%s\n", battery);
    printf("TU01_NTESTS\t%d\n", bbattery_NTests);
    for (i = 0; i < bbattery_NTests; i++) {
        printf("TU01_PVALUE\t%d\t%s\t%.17g\n", i,
               bbattery_TestNames[i] ? bbattery_TestNames[i] : "?",
               bbattery_pVal[i]);
    }
    printf("TU01_DONE\n");
}

int main(int argc, char *argv[])
{
    const char *battery;
    char *file;
    double nbits = 0.0;

    if (argc < 3) { usage(argv[0]); return 2; }
    battery = argv[1];
    file = argv[2];

    if (strcmp(battery, "smallcrush") != 0) {
        char *end = NULL;
        if (argc < 4) { usage(argv[0]); return 2; }
        nbits = strtod(argv[3], &end);
        if (end == argv[3] || *end != '\0' || nbits <= 0) {
            fprintf(stderr, "invalid <nbits>: %s\n", argv[3]);
            return 2;
        }
    }

    swrite_Basic = TRUE;   /* keep TestU01's normal detailed output */

    if (strcmp(battery, "rabbit") == 0) {
        if (nbits < 500) { fprintf(stderr, "Rabbit needs nbits >= 500\n"); return 2; }
        bbattery_RabbitFile(file, nbits);
    } else if (strcmp(battery, "alphabit") == 0) {
        bbattery_AlphabitFile(file, nbits);
    } else if (strcmp(battery, "blockalphabit") == 0) {
        bbattery_BlockAlphabitFile(file, nbits);
    } else if (strcmp(battery, "smallcrush") == 0) {
        unif01_Gen *gen = ufile_CreateReadBin(file, 1 << 20);
        bbattery_SmallCrush(gen);
        ufile_DeleteReadBin(gen);
    } else {
        usage(argv[0]);
        return 2;
    }

    print_pvalues(battery);
    return 0;
}
