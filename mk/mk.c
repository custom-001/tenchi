#include <stdio.h>

int main(int argc, char** argv) {
  if (argc < 2) { /* check if there is atleast one argument */
    fprintf(stderr, "cp: too little arguments!\n");
    return 1;
  }

  for (int i = 1; i < argc; ++i) {
    FILE* file = fopen(argv[i], "a"); /* make the file */

    if (!file) { /* check for errors */
      perror("fopen");
      return 1;
    }

    fclose(file); /* close the file */
  }
  return 0;
}
