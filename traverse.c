/*
 * code to detect traversal paths.
*/

#include <stdio.h>
#include <string.h>
#include <limits.h>
#include <stdlib.h>
#include <sys/times.h>
#include <time.h>
#include <unistd.h>

#define _PATH_MAX 4096

int travpath (char *trav, char *root)
{
	int alloc = strlen(trav) + strlen(root);
	char *ptr = (char *) malloc(alloc + 1);
	char rpath[_PATH_MAX];

	if (ptr == NULL) return -1;

	strncat(ptr, root, alloc);
	strncat(ptr, trav, alloc);

	*(ptr + strlen(ptr)) = 0;

	realpath(ptr, rpath);

	printf("root: %s\n", root);
	printf("traverse: %s\n", trav);
	printf("Real path: %s\n", rpath);

	printf("--\n%s\n%s\n%d\n--\n", ptr, rpath, strlen(ptr));

	if (strncmp(rpath, ptr, strlen(ptr)-1) == 0)
		return 1;

	return 0;	
}

int main (int argc, char **argv)
{	
	char *root = "/home/foo/";
	char *trav = "../../../..//../.././../../../../../../";
	clock_t start, end;
	struct tms t_start, t_end;
	long tps = sysconf(_SC_CLK_TCK);


	start = times(&t_start);
	printf("ret: %d\n", travpath(argv[1], root));
	end = times(&t_end);

	printf("elapsed: %3.2f\n", (float) ((clock_t)(end - start) / tps));
}
