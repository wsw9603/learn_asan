#include "foo.h"
#include <unistd.h>
#include <stdio.h>

int main(int argc, char **argv)
{
	int a = 3;
	int b = 4;
	//sleep(1000);
	printf("a: %d, b: %d, a+b: %d\n", a, b, foo(&a, &b + 8));

	return 0;
}
