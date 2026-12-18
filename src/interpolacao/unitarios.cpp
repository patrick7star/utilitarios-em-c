// Biblioteca padrão do C++:
#include <iostream>
#include <ranges>
#include <vector>
#include <set>
#include <iomanip>
#include <thread>
#include <chrono>
#include <fstream>
#include <array>
#include <memory>
#include <filesystem>
// Biblioteca padrão do C:
#include <csignal>
#include <cstdlib>
#include <cassert>
// Bibliotecas externas:
#include "interpola.hpp"

using namespace std;

TESTE imprime_100_numeros(void);
TESTE o_gato_faz(void);
TESTE atual_dimensao_da_tela_terminal(void);
TESTE citando_objetos_coloridos(void);
TESTE converte_grande_valor(void);

int main(int total, char* args[], char* envs[]) 
{
   using namespace cru;

   executa_testes_b(
      true, 5, 
         Unit(imprime_100_numeros, true),
         Unit(o_gato_faz, true),
         Unit(atual_dimensao_da_tela_terminal, true),
         Unit(citando_objetos_coloridos, true),
         Unit(converte_grande_valor, true)
         );
   #if defined(__unit_tests__) && defined(__linux__)
   #else
   #endif
}

TESTE converte_grande_valor(void)
{
   float value = 1234567.1234;
   string traducao = idiomatico::legivel::valor(value);

   cout << "Covertendo " << value << " para " << traducao << endl;
}

TESTE citando_objetos_coloridos(void)
{
   using namespace cru;

   string bola("bola");
   string porta("porta");
   char buffer_1[bola.length() * 10];
   char buffer_2[porta.length() * 10];

   colori_string_i(bola.c_str(), Azul, buffer_1);
   colori_string_i(porta.c_str(), Violeta, buffer_2);

   cout << "A " << buffer_1 << " bateu na " << buffer_2 << "." << endl;
}

TESTE atual_dimensao_da_tela_terminal(void)
{
   using namespace cru;

   struct TerminalSize result = obtem_dimensao();

   cout << "Dimensão:\n\t\b\b\b- linhas: " << (int)result.linhas
        << "\n\t\b\b\b- colunas: " << (int)result.colunas << endl;
}

TESTE imprime_100_numeros(void)
{
   cout << "Impressão de 100 números:" << endl;

   for (auto X: ranges::iota_view(1, 100))
      cout << X << '\t';
   cout << endl;
}

TESTE o_gato_faz(void)
   { cout << "Miau!!\n"; }

