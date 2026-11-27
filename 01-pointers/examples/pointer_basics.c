#include <stdio.h>

int main(void)
{
    int x = 42;
    int *p = &x;

    printf("x'in degeri       : %d\n", x);
    printf("x'in adresi       : %p\n", (void *)&x);
    printf("p'nin tuttugu     : %p\n", (void *)p);
    printf("p'nin gosterdigi  : %d\n", *p);

    *p = 100;
    printf("*p = 100 sonrasi x: %d\n", x);
    return 0;
}