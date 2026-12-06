#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "bbattery.h"

int main(int argc, char *argv[]) {
    if (argc != 4) {
        fprintf(stderr,
                "Usage: %s <battery> <file> <bits>\n",
                argv[0]);
        return 1;
    }

    char *battery = argv[1];
    char *filename = argv[2];
    double bits = atof(argv[3]);

    if (bits <= 0) {
        fprintf(stderr, "Invalid bit count\n");
        return 1;
    }

    if (strcmp(battery, "alphabit") == 0) {
        bbattery_AlphabitFile(filename, bits);
    } else if (strcmp(battery, "rabbit") == 0) {
        bbattery_RabbitFile(filename, bits);
    } else if (strcmp(battery, "blockalphabit") == 0) {
        bbattery_BlockAlphabitFile(filename, bits);
    } else {
        fprintf(stderr, "Unknown battery\n");
        return 1;
    }

    return 0;
}
