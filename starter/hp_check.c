/* ComEngPay licence check: training program for Part C of the term project.
   The WRITER changes the secret below and compiles it; the ANALYST receives only the binary.
   Compile:  gcc -O0 -o hp_check hp_check.c                                                  */
#include <stdio.h>
#include <string.h>

int check(const char *s) {
    return strcmp(s, "CHANGE-ME") == 0;   /* put your own secret here */
}

int main(void) {
    char buf[64];
    printf("Enter licence key: ");
    if (!fgets(buf, sizeof buf, stdin)) return 1;
    buf[strcspn(buf, "\n")] = 0;
    puts(check(buf) ? "Access granted" : "Access denied");
    return 0;
}
