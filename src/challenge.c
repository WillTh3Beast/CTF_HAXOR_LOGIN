#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include <time.h>

#define BUFFER_SIZE 64


void password_generator( char *pBuff, int len ) 
{
   const char charset[] = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWZYZ1234567890!@#$%^&*()-+=_";
   srand(time(NULL));

   for ( int i=0; i<len; i++ ) 
   {
      int key = rand() % (sizeof(charset) - 1);
      pBuff[i] = charset[key];
   }

   pBuff[len-1] = '\0';
}


int login() 
{
   char password[16];
   char buffer[BUFFER_SIZE];

   password_generator(password, sizeof(password));
   
   printf("################################\n");
   printf("# WELCOME TO HAXOR LOGIN PAGE! #\n");
   printf("################################\n\n");
   printf("Hello friend!\nWhat is the password: \n");
   
   scanf("%64s", buffer);
   
   if ( strcmp(password, buffer) == 0 ) 
   {
      printf("Success!\n");
      return 1;
   }
   
   printf(buffer);
   printf("\nIs not the password!\n");

   printf("Try again:\n");
   scanf("%64s", buffer);
   if ( strcmp(password, buffer) == 0 ) 
   {
      printf("Success!\n");
      return 1;
   }

   printf("I guess we aren't friends :(\n");
   
   return 0;
}

void real_login() 
{
   char buffer[BUFFER_SIZE];
   printf("Wow you figured out the password and made it to the real login page!\n");

   printf("Who are you?\n");
   
   scanf("%64s", buffer);

   printf("Nice to meet you! ");

   printf(buffer);
   
   printf("You are now my new friend! :)\n");

   printf("Pease enter the real password: \n");

   scanf("%s", buffer);

   printf("Attempting to login now....\n"); 

}



int main() 
{
   if ( login() ) 
   {
      real_login();
   }

   return 0;
}
