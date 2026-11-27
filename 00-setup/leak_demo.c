/* Bilerek bellek sızıntısı (memory leak) yapan program.
 * valgrind'in bu hatayı yakaladığını görmek için. */
#include <stdio.h>
#include <stdlib.h>

int main(void)
{
    int *dizi = malloc(5 * sizeof(int));   /* heap'ten 20 byte al */
    if (dizi == NULL) {
        return 1;
    }

    for (int i = 0; i < 5; i++) {
        dizi[i] = i * 10;
    }
    printf("dizi[4] = %d\n", dizi[4]);

    /* free(dizi);  <- BİLEREK yorum satırı: sızıntı var! */
    return 0;
}
