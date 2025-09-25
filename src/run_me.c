#include <stdlib.h>
#include <stdio.h>
#include <unistd.h>
int main(void) {

   (void)setuid(0);
   
   (void)system("cat flag.txt");

   return 0;

}
