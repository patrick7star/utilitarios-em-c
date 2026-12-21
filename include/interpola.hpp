#pragma once
/*   Há algumas coisas que foram feitas exclusivas para C, e quero portar 
 * elas para C++, pois são bem uteis. Como se trata de apenas algumas 
 * funcionalidades, e não módulos inteiros. Isso aqui terá um aglomerado de
 * funções de diversos módulos, e não todos inteiros, apenas algumas funções
 * bem específicas.
 *   A implementação terá várias destas funções encapsuladas de forma que elas
 * estejam mais idiomaticas com o C++.
 */

// Biblioteca padrão do C:
#include <string>
// API do Linux(Lib C):
#include <sys/time.h>
#include <time.h>

namespace cru {
   extern "C" {
     #include "teste.h"
     #include "terminal.h"
     #include "impressao.h"

     void executa_testes_b  (bool ativado, int total, ...);
     struct TerminalSize obtem_dimensao (void);
     bool colori_string_i (const char* In, enum Formatacao c, char* Out);
     bool aplica_formatacao_i
      (const char* In_s, EnumFmt In_c, EnumFmt In_e, char* Out);
   }
}

namespace idiomatico 
{
   namespace legivel 
   {
      // Valores gigantes com várias digitos distribuitos em bastantes 
      // classes.
      std::string valor (size_t);
      std::string valor (ssize_t);
      std::string valor (float);
      std::string valor (double);
      // Tradução de alguns tipos de tempo do sistema:
      std::string tempo (size_t);
      std::string tempo (double);
      std::string tempo (struct timespec);
      std::string tempo (struct timeval);
      // Tamanho em bytes.
      std::string tamanho(size_t);
   }
   /*Nota: por motivos conflitantes com o que foi importado do C, ele ficará 
           no espaços aninhados que você vê, e tem chamada completa no
           seguinte jeito 'idiomatico::legivel::valor'.
   */
}
