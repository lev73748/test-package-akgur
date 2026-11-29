#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int main(void) {
    printf("================================\n");
    printf("       C SYSTEM TEST\n");
    printf("================================\n");

    printf("[ OK ] Программа запущена\n");
    printf("[ OK ] Компилятор работает\n");

    int a = 10;
    int b = 20;

    if (a + b == 30)
        printf("[ OK ] Арифметика работает\n");

    char text[] = "Hello, World!";

    if (strlen(text) == 13)
        printf("[ OK ] Работа со строками работает\n");

    void *memory = malloc(128);

    if (memory != NULL) {
        printf("[ OK ] Выделение памяти работает\n");
        free(memory);
        printf("[ OK ] Освобождение памяти работает\n");
    }

    printf("[ OK ] Все тесты завершены\n");

    printf("================================\n");
    printf("       SYSTEM IS WORKING!\n");
    printf("================================\n");

    return 0;
}
