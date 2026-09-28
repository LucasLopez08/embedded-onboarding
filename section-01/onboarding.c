#include <stdio.h>
#include <stdlib.h>

void FizzBuzz(int n) {
        
         if (n% 3 == 0 && n% 5 == 0) {
             printf("FizzBuzz\n");
         } else if (n% 3 == 0) {
             printf("Fizz\n");
         } else if (n% 5 == 0) {
             printf("Buzz\n");
         } else {
             printf("%d\n", n);
         }
     }
int compare_ints(const void *a, const void *b)
{
    int x = *(const int *)a;
    int y = *(const int *)b;

    if (x > y)
        return -1;
    else if (x < y)
        return 1;
    else
        return 0;
}    

int main(void){
    printf("Hello, World!\n");
    
    int *numbers;
    numbers = malloc(20*sizeof(int));
    for (int i = 0; i < 20; i++) {
        numbers[i] = 20 - i;
    }
    
    qsort(numbers, 20, sizeof(int), compare_ints);
    for (int i = 0; i < 20; i++) {
        printf("%d\n", numbers[i]);
    }
    
    printf("Fizzbuzz using array:\n");
    for (int i=0; i<20; i++) {
        FizzBuzz(numbers[i]);
    }
    
    printf("Fizzbuzz from 1 to 30:\n");
    for (int i=1; i<31; i++) {
        FizzBuzz(i);
    }
    
        free(numbers);
    return 0;
}