/* validate.c: exact ends by bridge.c's J_exact / K_exact (file included unmodified) for lines "b x" on stdin */
#define main bridge_main
#include "bridge.c"
#undef main
int main(void) {
    unsigned long long b, x;
    while (scanf("%llu %llu", &b, &x) == 2) {
        base_t B; base_init(&B, b);
        printf("V %llu %llu %llu %llu\n", b, x, (unsigned long long)J_exact(&B, x), (unsigned long long)K_exact(&B, x));
        base_free(&B);
    }
    return 0;
}
