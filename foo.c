#include "foo.h"
int foo(int *a, int *b)
{
	int c = 0;
	int d = 10;
	return *(&c + 1);
	//return *a + *b;
}
