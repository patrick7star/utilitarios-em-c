#include "interpola.hpp"
#include <cstdlib>

using namespace std;

extern "C" {
   #include "legivel.h"

   char* valor_legivel_usize (size_t);
   char* valor_legivel_isize (int64_t);
   char* valor_legivel_f32   (float);
   char* valor_legivel_f64   (double);
}

string idiomatico::legivel::valor(double In)
{
   char* input = valor_legivel_f64(In);
   string output(input);
   
   free(input);
   return output;
}

string idiomatico::legivel::valor(float In)
{
   char* input = valor_legivel_f32(In);
   string output(input);
   
   free(input);
   return output;
}
