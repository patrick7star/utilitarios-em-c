#include "interpola.hpp"
#include <cstdlib>

using namespace std;

extern "C" {
   #include "legivel.h"

   char* valor_legivel_usize (size_t);
   char* valor_legivel_isize (int64_t);
   char* valor_legivel_f32   (float);
   char* valor_legivel_f64   (double);

   char* tempo_legivel_double   (double);
   char* tempo_legivel_usize    (size_t);
   char* tempo_legivel_timespec (struct timespec);
   char* tempo_legivel_timeval  (struct timeval);
}

string idiomatico::legivel::tamanho(size_t In)
{
   char* input = tamanho_legivel(In);
   string output(input);
   free(input);
   return output;
}

string idiomatico::legivel::tempo(double In)
{
   char* input = tempo_legivel_double(In);
   string output(input);
   free(input);
   return output;
}

string idiomatico::legivel::tempo(size_t In)
{
   char* input = tempo_legivel_usize(In);
   string output(input);
   free(input);
   return output;
}

string idiomatico::legivel::tempo(struct timespec In)
{
   char* input = tempo_legivel_timespec(In);
   string output(input);
   free(input);
   return output;
}

string idiomatico::legivel::tempo(struct timeval In)
{
   char* input = tempo_legivel_timeval(In);
   string output(input);
   free(input);
   return output;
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

string idiomatico::legivel::valor(size_t In)
{
   char* input = valor_legivel_usize(In);
   string output(input);
   
   free(input);
   return output;
}

string idiomatico::legivel::valor(int64_t In)
{
   char* input = valor_legivel_isize(In);
   string output(input);
   
   free(input);
   return output;
}
