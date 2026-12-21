#   Todas bibliotecas de módulos e submódulos, e testes unitários e
# integrais serão encontrados organizados abaixo. Você poderá compilar,
# copia-los, exclui-los de forma coletiva ou indivídual.
# --- --- --- --- --- --- --- --- --- --- --- --- --- --- --- --- --- --- -
# ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~
# 'ponto' não está terminado!
.PHONY = test-estringue test-conversao test-impressao

# Quase todos testes de módulo abaixo usam o 'módulo teste'. Aqui vai
# a ligação ao sua lib compartilhada, assim não é preciso escrever toda
# vez isso no final de cada teste, apenas usar a variável.
TESTADOR_DYLIB	= -Lbin/shared -lteste -ltempo -llegivel -lterminal -lm
TESTADOR_OBJ	= build/teste.o build/tempo.o build/terminal.o build/legivel.o
TESTADOR_STLIB	= -Lbin/static -lbasico -lvisualiza -lm
HEADERS			= ./include/
DLL				= ./bin/shared
# Isso está sendo coloca, pois o WSL(uso no Windows), apenas tem o
# compilador GCC, não o Clang. Ambos 'clang' e 'gcc' podem ser igualados,
# assim é possivel fazer-lo apenas com o 'gcc', respeitando o que já foi
# feito na plataforma Linux com o 'clang' também.
CC			= /usr/bin/gcc
CLANG		= $(CC)
# Salva mais um backup deste projeto. Entretanto, antes de executar tal,
# mude a atual versão para não reescreve o último, pois é isso que vai
# acontecer.
VERSAO	= v1.4.0
OPCOES	= --exclude=ut* -cvf
NOME		= utilitarios.$(VERSAO).tar
LOCAL		= ../versions
CONTEUDO = include/ src/ tests/*.c Makefile

# Cria estrutura onde artefatos compilados, de todos tipos, serão
# depositados:
constroi-raiz:
	@mkdir --parents --verbose bin/shared
	@mkdir --parents --verbose bin/static
	@mkdir --parents --verbose bin/tests
	@mkdir --parents --verbose build

#lista todos compilados:
listagem-compilacao:
	exa --tree --sort=changed --reverse bin/ build/


# roda todos testes unitários da biblioteca:
roda-todos-testes-unitarios:
	@echo "Rodandos todos testes-unitários ..."
	@$(EXE_SET_REF)
	@$(EXE_FA_REF)
	bin/tests/ut_conjunto_ref_i
	bin/tests/ut_hashtable_ref
	bin/tests/ut_lista_array_ref
	bin/tests/ut_pilha_ligada

# limpando todos executáveis no diretório.
limpa-build:
	rm -v build/*
limpa-testes-integrais:
	rm -v bin/tests/*
limpa-bibliotecas:
	rm -v bin/static/*
	rm -v bin/shared/*
clean:
	rm -fv build/*.o testes/ut*
	rm -frv bin/
	rmdir build/

salva:
	tar $(OPCOES) $(LOCAL)/$(NOME) $(CONTEUDO)

# visualizar todos backups deste projeto.
lista-backups:
	@echo "\nTodos backups feitos:\n"
	@ls -hs --sort=time -1 $(LOCAL)/utilitarios*.tar

# Listagem de todos testes por tamanho:
lista-todos-testes:
	@echo "\nTodos testes já compilados:\n"
	@du -hs bin/tests/
	@du -b bin/tests/*

limpa:
	@echo "\nExcluindo tudo que já foi compilado ...\n"
	@rm -frv bin/ build/

# === === ===  === === === === === === === === === === === === === === ====
#
#							Compila/ou Executa Todos Grupos:
#			   	Objetos, Testes Unitários, Bibliotecas e etc.
#
#  Existe grupos de binários, que são muito uteis que sejam compilados
# primeiro, ou em forma de grupos. Isso ajuda no processo de automatização
# de compilação. Feito tais, compilar tudo que foi feito, será preciso de
# apenas um simples comando.
#
#								Bibliotecas Estáticas:
#
#	O negócio deste algoritmo é agrupar alguns tipos de bibliotecas, com
# traços em comum, em apenas um grupo. A parte de 'coleções' é óbvia, eles
# meio que estão todas num subdiretório. Entretanto, os demais, são mais
# espalhados. Alguns, compartilharão a mesma lib, pois tem algunas funções
# e utilitários, que são tipo uma interseção.
#
#	Legendas Importantes:
#		stlib - static library(biblioteca estática)
#		dylib - dynamic library(biblioteca dinâmica/compartilhada)
#		test  - obviamente 'teste'.
#		obj	- arquivo objeto.
#		run	- rodar os testes
#		all	- fazer tudo acima de cada subgrupo.
# === === ===  === === === === === === === === === === === === === === ====
all-principais: constroi-raiz all-teste all-legivel \
					 all-terminal all-ponto all-progresso all-estringue \
					 all-aleatorio

obj-principais: obj-legivel obj-terminal obj-tempo obj-teste \
					 obj-aleatorio obj-ponto obj-progresso obj-estringue

dylib-principais: lib-progresso lib-legivel lib-tempo lib-terminal \
						lib-aleatorio lib-teste lib-ponto lib-estringue

test-principais: test-terminal test-ponto test-aleatorio test-tempo \
					  test-legivel test-estringue test-teste

run-principais: run-teste run-terminal run-ponto run-tempo run-estringue \
					 run-progresso run-aleatorio
# ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~
all-colecoes: constroi-raiz obj-colecoes lib-colecoes test-colecoes

obj-colecoes: obj-conjunto-ref obj-hashtable-ref obj-fila-circular-ref \
				  obj-pilha-ligada-ref obj-lista-array-ref obj-fila-ligada-ref \
				  obj-deque-ligada-ref obj-fila-array-ref

lib-colecoes:	lib-hashtable-ref lib-pilha-ligada-ref \
					lib-fila-circular-ref lib-lista-array-ref \
					lib-fila-ligada-ref

test-colecoes: test-conjunto-ref test-hashtable-ref \
	test-pilha-ligada-ref test-lista-posicional-ref test-lista-array-ref \
	test-fila-ligada-ref

# ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~
obj-visualizacao: obj-impressao obj-legivel obj-progresso

obj-computacao: obj-ponto obj-memoria obj-combinatoria obj-aleatorio \
					 obj-estringue obj-conversao

# ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~~~ ~
# Compilação focada em junção de bibliotecas estáticas.

stlib-all: constroi-raiz stlib-basic stlib-collections stlib-display \
			  stlib-computing
	@echo "Todos os pacotes de binários estáticos foram compilados."

stlib-basic: obj-principais obj-lista-array-ref
	@ar crs bin/static/libbasico.a \
		build/legivel.o build/tempo.o  build/teste.o build/terminal.o \
		build/aleatorio.o build/ponto.o build/progresso.o \
		build/estringue.o build/lista-array-ref.o -lm
	@echo "Biblioteca 'libbasico.a' criada com sucesso."

stlib-collections: obj-colecoes
	@ar crs bin/static/libcolecoes.a \
		build/deque-ligada-ref.o build/fila-ligada-ref.o  \
		build/lista-array-ref.o  build/hashtable-ref.o \
		build/fila-array-ref.o build/filacircularref.o \
		build/pilha-ligada-ref.o build/conjuntoref.o \
		build/primitivos.o
	@echo "Biblioteca 'libcolecoes.a' criada com sucesso."

stlib-display: obj-lista-array-ref obj-visualizacao
	@ar crs bin/static/libvisualiza.a \
				build/impressao.o build/lista-array-ref.o \
				build/legivel.o build/progresso.o
	@echo "Biblioteca 'libvisualiza.a' criada com sucesso."

stlib-computing: obj-computacao
	@ar crs bin/static/libcomputa.a \
				build/aleatorio.o build/combinatoria.o build/memoria.o \
				build/estringue.o build/conversao.o build/ponto.o
	@echo "Biblioteca 'libcomputa.a' criada com sucesso."

stlib-everything: obj-principais obj-colecoes obj-impressao \
						obj-combinatoria obj-memoria obj-conversao
	@ar crs bin/static/libutilitarios.a \
			build/legivel.o build/tempo.o  build/teste.o build/terminal.o \
			build/aleatorio.o build/ponto.o build/progresso.o \
			build/estringue.o build/lista-array-ref.o -lm build/impressao.o  \
				build/legivel.o build/progresso.o \
			build/aleatorio.o build/combinatoria.o build/memoria.o \
			build/estringue.o build/conversao.o \
				build/deque-ligada-ref.o build/fila-ligada-ref.o  \
				build/lista-array-ref.o  build/hashtable-ref.o \
				build/fila-array-ref.o build/filacircularref.o \
				build/pilha-ligada-ref.o build/conjuntoref.o
	@echo "Biblioteca condensada 'libutilitarios.a' criada."

# === === ===  === === === === === === === === === === === === === === ====
# 									Módulo Teste
# === === ===  === === === === === === === === === === === === === === ====
COMPILA_TST = -D__unit_tests__ -D__debug__ -D__debug__executa_testes_b
DEPS_TST 	= build/tempo.o build/legivel.o build/terminal.o
EXE_TST 		= bin/tests/ut-teste

all-teste: obj-teste test-teste lib-teste

obj-teste:
	@$(CC) -Wall -O3 -Os -I include/ -c -o build/teste.o src/teste.c
	@echo "Gerou o arquivo objeto 'teste.o' em 'build'."

lib-teste: obj-teste
	@ar crs bin/static/libteste.a build/teste.o build/legivel.o \
		build/tempo.o build/terminal.o
	@echo "Compilação da biblioteca estática 'libteste.a'."
	@$(CC) -I$(HEADERS) -Wall -O3 -Oz -fPIC \
		-c -o build/teste-dylib.o src/teste.c  \
		-Lbin/static -lteste -lm
	@$(CC) -I$(HEADERS) -o bin/shared/libteste.so -shared build/teste-dylib.o
	@echo "Compilação da biblioteca compartilhada 'libteste.so'."

test-teste: obj-tempo obj-legivel obj-terminal obj-progresso
	@$(CC) -Isrc/teste -Iinclude -Wall -Werror \
		-c -o build/amostras.o src/teste/amostras.c
	@$(CC) -Wall -Iinclude $(COMPILA_TST) \
		-c -o build/test-teste.o src/teste.c
	@$(CC) -O0 -g3 -Iinclude/ $(COMPILA_TST) \
		-o $(EXE_TST) build/test-teste.o \
		$(DEPS_TST) build/progresso.o build/amostras.o -lm
	@echo "Compilado os testes-unitários de 'teste.c' em bin/tests."

check-teste:
	@echo "checando a sintaxe do 'teste.c' ..."
	$(CC) -I include/ $(COMPILA_TESTE) -Wall src/teste.c $(OBJS_TESTE) -lm

run-teste:
	./$(EXE_TST)

clean-teste:
	rm -v build/teste* bin/*/*teste*

# === === ===  === === === === === === === === === === === === === === ====
# 									Módulo Terminal
# === === ===  === === === === === === === === === === === === === === ====
EXE_TERM = ./bin/tests/ut_terminal

all-terminal: obj-terminal test-terminal lib-terminal

obj-terminal:
	@$(CC) -O3 -Os -I include -c src/terminal.c -o build/terminal.o
	@echo "Gerou o arquivo objeto 'terminal.o' em 'build'."

lib-terminal:
	@$(CLANG) -I include/ -fPIC -Wall -O3 \
		-c -o build/terminal-dylib.o src/terminal.c
	@$(CLANG) -I include/ -shared -fPIC -Wall \
		-o bin/shared/libterminal.so build/terminal-dylib.o
	@echo "Biblioteca compartilhada 'libterminal.so'compilada."
	@ar crs bin/static/libterminal.a build/terminal.o
	@echo "Compilação de uma biblioteca estática."

test-terminal:
	@echo "Compilando artefato 'terminal_teste.o' em 'build' ..."
	@$(CLANG) -std=gnu18 -Wall -I ./include -c \
		-D__debug__ -D__unit_tests__ \
		-o build/terminal-teste.o src/terminal.c
	@$(CLANG) -O0 -o $(EXE_TERM) build/terminal-teste.o
	@echo "Link do objeto 'teste-main' feito com sucesso."

run-terminal:
	./$(EXE_TERM)

clean-terminal:
	@rm -vf $(EXE_TERM)

# === === ===  === === === === === === === === === === === === === === ====
# 									Módulo Ponto
# === === ===  === === === === === === === === === === === === === === ====
EXE_PONTO = bin/tests/ut_ponto
DEPS_PONTO = $(TESTADOR_ST) -lm

all-ponto: obj-ponto test-ponto lib-ponto

obj-ponto:
	@$(CLANG) -O3 -Os -I include/ -Wall -c -o build/ponto.o src/ponto.c
	@echo "Gerou o arquivo objeto 'ponto.o' em 'build'."

lib-ponto:
	@$(CLANG) -std=gnu2x -I include/ -shared -fPIC -Wall \
		-o build/ponto-dylib.o src/ponto.c
	@$(CLANG) -I$(HEADERS) -shared \
		-o bin/shared/libponto.so  \
			build/ponto-dylib.o
	@echo "Biblioteca compartilhada 'libponto.so' compilada."

test-ponto:
	@$(CC) -O0 -Wall -Iinclude/ -D_UT_PONTO -Wno-main \
			-c -o build/ponto-teste.o src/ponto.c
	@$(CC) -Iinclude/ -o $(EXE_PONTO) build/ponto-teste.o $(DEPS_PONTO)
	@echo "Compilado os testes-unitários de 'ponto.c' em bin/tests."

run-ponto:
	./$(EXE_PONTO)

clean-ponto:
	@rm -vf $(EXE_PONTO)

# === === ===  === === === === === === === === === === === === === === ====
# 									Módulo Aleatório
# === === ===  === === === === === === === === === === === === === === ====
EXE_RANDOM = bin/tests/ut-aleatorio

all-aleatorio: obj-aleatorio test-aleatorio lib-aleatorio

obj-aleatorio:
	@$(CC) -O3 -Os -I$(HEADERS) -Wall -Werror \
		-c -o build/aleatorio.o src/aleatorio.c
	@echo "Gerou o arquivo objeto 'aleatorio.o' em 'build'."

test-aleatorio:
	@$(CC) -I$(HEADERS) -Wall -O0 -D__debug__ -DUT_ALEATORIO \
		-c -o build/aleatorio-test.o src/aleatorio.c
	@echo "Gerado o objeto aleatorio-test.o em 'build'."
	@$(CC) -I$(HEADERS) -o $(EXE_RANDOM) build/aleatorio-test.o \
			 $(TESTADOR_STLIB)
	@echo "Compilado os testes-unitários de 'aleatorio' em bin/tests."

lib-aleatorio:
	@$(CC) -std=gnu2x -I include/ -shared -fPIC -Wall \
		-o build/aleatorio-dylib.o src/aleatorio.c
	@$(CC) -I$(HEADERS) -shared \
		-o bin/shared/libaleatorio.so \
			build/aleatorio-dylib.o
	@echo "Biblioteca compartilhada 'libaleatorio.so' compilada."
	@ar crs bin/static/libaleatorio.a build/aleatorio.o
	@echo "Biblioteca estática 'libaleatorio.a' compilada."

run-aleatorio:
	./$(EXE_RANDOM)

clean-aleatorio:
	@rm -vf $(EXE_RANDOM)

# === === ===  === === === === === === === === === === === === === === ====
# 									Módulo Tempo
# === === ===  === === === === === === === === === === === === === === ====
TEMPO_VERBOSE = -D_DEBUG_ALTERA_STATUS \
					 -D_DEBUG_CRIA_TEMPORIZADOR \
					 -D_DEBUG_DESTROI_TEMPORIZADOR \
					 -D_DEBUG_DESTROI_CRONOMETRO \
					 -D_DEBUG_CRIA_CRONOMETRO
TEMPO_FLAGS  = -I include -std=gnu18 -lm -Wall

EXE_TIME 	 = bin/tests/ut_tempo
EXE_TIME_I 	 = bin/shared/libtempo.so
EXE_TIME_II  = bin/static/libtempo.a
MACROS_TIME	 = -D_UT_TEMPO -D_DEBUG_CRIA_CRONOMETRO \
					-D_DEBUG_DESTROI_CRONOMETRO

all-tempo: obj-tempo test-tempo lib-tempo

obj-tempo:
	@$(CC) -O3 -Os -Wall -Werror -c -I include/ src/tempo.c -o build/tempo.o
	@echo "Gerou o arquivo objeto 'tempo.o' em 'build'."

test-tempo:
	$(CC) $(MACROS_TIME) -Wall -Werror -O0 -Iinclude \
		-c -o build/tempo-teste.o src/tempo.c
	$(CC) -o bin/tests/ut_tempo build/legivel.o build/tempo-teste.o -lm
	@echo "Compilado os testes-unitários de 'tempo' em bin/tests."

lib-tempo:
	@$(CC) -O3 -Os -Wall -I$(HEADERS) -fPIC \
		-c -o build/tempo-dylib.o src/tempo.c
	@$(CC) -I include/ -shared -o $(EXE_TIME_I) build/tempo-dylib.o
	@echo "compilação de uma biblioteca compartilhada."
	@ar crs $(EXE_TIME_II) build/tempo.o
	@echo "compilação de uma biblioteca estática."

run-tempo:
	./$(EXE_TIME)

clean-tempo:
	@rm -vf $(EXE_TIME_II) $(EXE_TIME)

# === === ===  === === === === === === === === === === === === === === ====
# 									Modulo Estringue
# === === ===  === === === === === === === === === === === === === === ====
all-estringue: obj-estringue lib-estringue test-estringue

obj-estringue:
	@$(CC) -Os -Wall -Werror -Iinclude \
			-c -o build/estringue.o src/estringue.c
	@echo "Gerou o arquivo objeto 'estringue.o' em 'build'."

lib-estringue: obj-lista-array-ref
	@$(CC) -I$(HEADERS) -fPIC -c -o build/estringue-dylib.o src/estringue.c
	@$(CC) -I$(HEADERS) -shared \
				-o bin/shared/estringue.so \
					build/estringue-dylib.o
	@echo "Biblioteca compartilhada 'libestringue.so' compilada."
	@ar crs bin/static/libestringue.a \
				build/estringue.o \
				build/lista-array-ref.o
	@echo "Biblioteca estática 'libestringue.a' compilada."

test-estringue:
	@$(CC) -I$(HEADERS) -ggdb -O0 -Wall -D__debug__ -D__unit_tests__ \
      -c -o build/estringue-test.o src/estringue.c
	@$(CC) -I$(HEADERS) \
		-o bin/tests/ut-estringue \
			build/estringue-test.o \
		$(TESTADOR_STLIB) -lm -lcolecoes
	@echo "Compilado os testes-unitários de 'estringue' em bin/tests."

run-estringue:
	./bin/tests/ut-estringue

clean-estringue:
	@rm -vf	build/estringue-test.o bin/static/libestringue.a bin/tests/ut-estringue


# === === ===  === === === === === === === === === === === === === === ====
# 									Módulo Legível
# === === ===  === === === === === === === === === === === === === === ====
EXE_LEGIVEL		= bin/tests/ut_legivel
EXE_LEGIVEL_I  = bin/shared/liblegivel.so
EXE_LEGIVEL_II = bin/static/liblegivel.a
DEPS_LEGIVEL 	= build/teste.o build/tempo.o build/terminal.o

all-legivel: obj-legivel test-legivel lib-legivel

obj-legivel:
	@$(CC) -I$(HEADERS) -O3 -Os -c src/legivel.c -o build/legivel.o
	@echo "Gerou o arquivo objeto 'legivel.o' em 'build'."

test-legivel:
	@$(CC) -I$(HEADERS) -D_UT_LEGIVEL -D__unit_tests__ \
		-std=gnu2x -O0 -Wall -Werror \
		-c -o build/legivel-teste.o src/legivel.c
	@$(CC) -I$(HEADERS) -o $(EXE_LEGIVEL) build/legivel-teste.o \
		$(DEPS_LEGIVEL) -lm
	@echo "Compilado os testes-unitários de 'legivel' em bin/tests."

lib-legivel:
	@$(CC) -I$(HEADERS) -O3 -Os -fPIC \
		-c src/legivel.c -o build/legivel-dylib.o
	@$(CC) -o $(EXE_LEGIVEL_I) -shared build/legivel-dylib.o -lm
	@echo "Compilação de uma biblioteca compartilhada 'liblegivel.so'."
	@ar crs $(EXE_LEGIVEL_II) build/legivel.o
	@echo "Compilação de uma biblioteca estática 'libprogresso.a'."

run-legivel:
	./$(EXE_LEGIVEL)

clean-legivel:
	rm -vf bin/*/*legivel* build/legivel*

# === === ===  === === === === === === === === === === === === === === ===
# 									Módulo Progresso
# === === ===  === === === === === === === === === === === === === === ===
EXE_PROG    = bin/tests/ut_progresso
LIB_SO_PROG = ./bin/shared/libprogresso.so
LIB_A_PROG  = ./bin/static/libprogresso.a

all-progresso: obj-progresso lib-progresso test-progresso

obj-progresso:
	@$(CLANG) -O3 -Os -I$(HEADERS) -Wall \
		-c -o build/progresso.o src/progresso.c
	@echo "Gerou o arquivo objeto 'progresso.o' em 'build'."

lib-progresso:
	@$(CLANG) -I$(HEADERS) -O3 -Oz -fPIC \
		-c -o build/progresso-dylib.o src/progresso.c
	@$(CLANG) -I$(HEADERS) -o $(LIB_SO_PROG) -shared build/progresso-dylib.o
	@echo "Compilação de uma biblioteca compartilhada 'libprogresso.so' em \
			 'bin/shared'."

test-progresso:
	@$(CLANG) -O0 -std=gnu2x -I$(HEADERS) -Wall -D__unit_tests__ \
		-c -o build/progresso-teste.o src/progresso.c
	@$(CLANG) -I$(HEADERS) \
		-o $(EXE_PROG) build/progresso-teste.o -lm $(TESTADOR_ST)
	@echo "Compilado os testes-unitários de 'progresso' em bin/tests."

run-progresso:
	./bin/tests/ut_progresso

clean-progresso:
	@rm -vf build/progresso.o build/progresso-teste.o \
		bin/tests/ut_progresso bin/shared/libprogresso.so \
		bin/static/libprogresso.a

# === === ===  === === === === === === === === === === === === === === ====
# 									Módulo Conversão
# === === ===  === === === === === === === === === === === === === === ====
all-conversao: obj-conversao lib-conversao test-conversao

obj-conversao:
	@$(CLANG) -Iinclude/ -Wall -O3 -Oz -c -o build/conversao.o src/conversao.c
	@echo "Gerou o arquivo objeto 'conversao.o' em 'build'."

lib-conversao:
	@$(CLANG) -std=gnu2x -I include/ -shared -fPIC -Wextra -Wall \
		-o bin/shared/libconversao.so build/conversao.o
	@echo "Biblioteca compartilhada 'libconversao.so' compilada."
	@ar crs bin/static/libconversao.a build/conversao.o
	@echo "Biblioteca estática 'libconversao.a' compilada."

obj-test-conversao:
	@$(CLANG) -Iinclude -Wall -Werror -pedantic -std=c17 \
		-D__unit_tests__ -D__debug__ \
		-c -o build/conversao-teste.o src/conversao.c
	@echo "Objeto dos testes de 'conversão' compilado."

test-conversao: obj-test-conversao
	@$(CLANG) -I include/ -o bin/tests/ut_conversao build/conversao-teste.o \
		-lm -Lbin/shared -lteste -ltempo -llegivel -lterminal
	@echo "Compilado os testes-unitários de 'conversao' em bin/tests."

run-conversao:
	./bin/tests/ut_conversao

clean-conversao:
	@rm -vf build/conversao.o build/conversao-teste.o \
		bin/tests/ut_conversao bin/shared/libconversao.o \
		bin/static/libconversao.a

# === === ===  === === === === === === === === === === === === === === ===
# 									Modulo Impressão
# === === ===  === === === === === === === === === === === === === === ===
all-impressao: obj-impressao lib-impressao test-impressao

obj-impressao:
	@$(CLANG) -O3 -Iinclude/ -std=gnu2x -Wall -Werror -pedantic \
		-c -o build/impressao.o src/impressao.c
	@echo "Gerou o arquivo objeto 'impressao.o' em 'build'."

lib-impressao: obj-lista-array-ref lib-lista-array-ref
	@$(CLANG) -I$(HEADERS) -Wall -fPIC -O3 -Oz \
		-c -o build/impressao-dylib.o src/impressao.c
	@$(CLANG) -I$(HEADERS) -shared \
		-o bin/shared/libimpressao.so \
			build/impressao-dylib.o \
			build/lista-array-ref-dylib.o
	@echo "Biblioteca compartilhada 'libimpressao.so' compilada."
	@ar crs bin/static/libimpressao.a \
				build/impressao.o build/lista-array-ref.o
	@echo "Biblioteca estática 'libimpressao.a' compilada."

test-impressao:
	@$(CLANG) -Iinclude/ -g3 -O0 -Wall -D__unit_tests__ -D__debug__ \
		-c -o build/impressao-teste.o src/impressao.c
	@$(CLANG) -o bin/tests/ut-impressao build/impressao-teste.o \
					$(TESTADOR_STLIB)  -lm -lcolecoes
	@echo "Compilado os testes-unitários de 'impressao' em bin/tests."

run-impressao:
	./bin/tests/ut_impressao

clean-impressao:
	@rm -v -f bin/tests/ut_impressao build/impressao-teste.o \
		build/impressao.o bin/shared/libimpressao.so bin/static/libimpressao.a

# === === ===  === === === === === === === === === === === === === === ====
# 									Módulo Combinatória
# === === ===  === === === === === === === === === === === === === === ====
STLIB_CBT 	= bin/static/libcombinatoria.a
DYLIB_CBT 	= bin/shared/libcombinatoria.so
EXE_CBT 		= bin/tests/ut_combinatoria
OBJ_TST_CBT = build/combinatoria-teste.o
OBJ_CBT		= build/combinatoria.o

all-combinatoria: obj-combinatoria lib-combinatoria test-combinatoria

obj-combinatoria:
	@$(CLANG) -I$(HEADERS) -O3 -Oz -Wall -c -o $(OBJ_CBT) src/combinatoria.c
	@echo "Objeto do módulo 'combinatória' gerado."

lib-combinatoria: obj-combinatoria
	@$(CLANG) -I$(HEADERS) -shared -fPIC -o $(DYLIB_CBT) $(OBJ_CBT) \
		-Lbin/static -lmemoria
	@echo "Biblioteca compartilhada 'libcombinatoria.so' compilada."
	@ar crs  $(STLIB_CBT) $(OBJ_CBT)
	@echo "Biblioteca estática 'libcombinatoria.a' compilada."

test-combinatoria:
	$(CLANG) -I$(HEADERS) -c -Wall -D__unit_tests__ -D__debug__ \
		-o $(OBJ_TST_CBT) src/combinatoria.c
	$(CLANG) -I$(HEADERS) -o $(EXE_CBT) $(OBJ_TST_CBT) \
		 $(DEPS_RANDOM) -lm -limpressao -llegivel -lmemoria
	@echo "Teste do módulo 'combinatória' gerado."

run-combinatoria:
	./bin/tests/ut_combinatoria

# === === ===  === === === === === === === === === === === === === === ====
# 									Módulo Memória
# === === ===  === === === === === === === === === === === === === === ====
all-memoria: obj-memoria test-memoria lib-memoria

obj-memoria:
	@$(CC) -O3 -I$(HEADERS) -Wall -Werror -c -o build/memoria.o src/memoria.c

test-memoria:
	@$(CC) -I$(HEADERS) -O0 -D__unit_tests__ -Wall \
		-c -o build/memoria-teste.o src/memoria.c
	@$(CC) -I$(HEADERS) -o bin/tests/ut_memoria build/memoria-teste.o
	@echo "Teste 'ut_memoria' compilado."

lib-memoria:
	@$(CC) -I$(HEADERS) -fPIC -c -o build/memoria-dylib.o src/memoria.c
	@$(CC) -I$(HEADERS) -shared \
			-o bin/shared/libmemoria.so \
				build/memoria-dylib.o
	@echo "Biblioteca compartilhada 'libmemoria.so' compilada."

run-memoria:
	@bin/tests/ut_memoria

# === === ===  === === === === === === === === === === === === === === ====
# 						 	Modulo Interpolação
# === === ===  === === === === === === === === === === === === === === ====
test-interpola: obj-interpola
	g++ -I include/ -o bin/tests/ut-interpolocao-i \
							 src/interpolacao/unitarios.cpp build/interpola.o \
		-Lbin/static -lbasico -lvisualiza	

obj-interpola:
	g++ -I./include -O3 -Os \
		 -c -o build/interpola.o src/interpolacao/interpola.cpp
# === === ===  === === === === === === === === === === === === === === ====
# 						 	Modulo HashTable Referência
# === === ===  === === === === === === === === === === === === === === ====
EXE_HT_REF		= bin/tests/ut-hashtableref
SRC_HT_REF		= src/estrutura-de-dados/hashtable_ref.c
OBJ_TST_HT_REF	= build/hashtableref-test.o
FLAGS_HT_REF	= -Wno-unused-variable -Wno-main

all-hashtable-ref: obj-hashtable-ref lib-hashtable-ref test-hashtable-ref

obj-hashtable-ref:
	@$(CLANG) -O3 -Oz -std=c2x -I include/ -Wall \
		-c -o build/hashtable-ref.o $(SRC_HT_REF)
	@echo "Gerou o arquivo objeto 'hashtable-ref.o', em 'build'."

lib-hashtable-ref:
	@$(CLANG) -std=gnu2x -I$(HEADERS) -fPIC -Wall -O3 \
		-c -o build/hashtableref-lib.o $(SRC_HT_REF)
	@echo "Compilado o objeto 'hashtableref-lib.o'."
	@$(CLANG) -I$(HEADERS) -shared \
		-o bin/shared/libhtref.so build/hashtableref-lib.o
	@echo "Biblioteca compartilhada 'libhtref.so' compilada."

test-hashtable-ref:
	@$(CC) -D__unit_tests__ -I./include $(FLAGS_HT_REF) -std=c18 -Wall \
		-c -o $(OBJ_TST_HT_REF) $(SRC_HT_REF)
	@$(CC) -I./include -o $(EXE_HT_REF) $(OBJ_TST_HT_REF) \
			 -L./bin/static/ -lbasico -lm -lcolecoes -lcomputa
	@echo "Teste 'ut-hashtableref' compilado."

check-hashtable-ref:
	$(CC) -fanalyzer -Wall -std=c18 $(BUILD_HT_REF) $(TESTADOR)

clean-hashtable-ref:
	@rm -f -v $(EXE_HT_REF) $(BUILD_HT_REF) build/hashtable-ref.o \
		bin/static/libhtref.a bin/shared/libhtref.so

# === === ===  === === === === === === === === === === === === === === ====
#									Módulo Conjunto
# === === ===  === === === === === === === === === === === === === === ====
EXE_TEST_SET_REF	= bin/tests/ut-conjuntoref
EXE_DYLIB_SET_REF = bin/shared/libconjref.so
SRC_SET_REF 		= src/estrutura-de-dados/conjunto_ref.c
OBJ_TEST_SET_REF	= build/conjuntoref-test.o
OBJ_SET_REF			= build/conjuntoref.o
OBJ_DYLIB_SET_REF = build/conjuntoref-dylib.o

# Compila tudo acima, mas não rota o testes, ou exclui o que foi compilado.
all-conjunto-ref: obj-conjunto-ref lib-conjunto-ref test-conjunto-ref

obj-conjunto-ref:
	@$(CLANG) -std=gnu2x -O3 -Oz -I$(HEADERS) -Wall -Werror -pedantic \
			 	 -c -o $(OBJ_SET_REF) $(SRC_SET_REF)
	@echo "Gerou o arquivo objeto 'conjuntoref.o', em 'build'."
	@$(CLANG) -std=gnu2x -O3 -Oz -I$(HEADERS) -Wall -Werror -pedantic \
			 	 -c -o build/primitivos.o src/estrutura-de-dados/primitivos.c
	@echo "Gerou o arquivo objeto 'primitivos.o', em 'build'."

test-conjunto-ref:
	@$(CLANG) -O0 -std=gnu18 -I$(HEADERS) \
				-Wall -Werror -pedantic -D__unit_tests__ \
				-c -o $(OBJ_TEST_SET_REF) $(SRC_SET_REF)
	@$(CLANG) -I$(HEADERS) -o $(EXE_TEST_SET_REF) \
				build/primitivos.o $(OBJ_TEST_SET_REF) \
				-lm $(TESTADOR_STLIB)
	@echo "Teste 'ut-conjuntoref' compilado."

lib-conjunto-ref:
	@$(CLANG) -I$(HEADERS) -fPIC -Wall -O3 -Oz \
				 -c -o $(OBJ_DYLIB_SET_REF) $(SRC_SET_REF)
	@echo "Objeto 'conjunto-ref.o' compilado."
	@$(CLANG) -I$(HEADERS) -shared \
				 -o $(EXE_DYLIB_SET_REF) $(OBJ_DYLIB_SET_REF) build/primitivos.o
	@echo "Biblioteca compartilhada 'libconjref.so' compilada."

run-conjunto-ref:
	./$(EXE_SET_REF)

clean-conjunto-ref:
	@rm -fv	$(EXE_TEST_SET_REF) $(OBJ_DYLIB_SET_REF) $(OBJ_SET_REF) \
				$(EXE_DYLIB_SET_REF)  $(OBJ_TEST_SET_REF)

# === === ===  === === === === === === === === === === === === === === ====
# 						 	Modulo Lista-Array Referência
# === === ===  === === === === === === === === === === === === === === ====
SRC_LA_REF		  = src/estrutura-de-dados/listaarray_ref.c
OBJ_LA_REF	     = build/lista-array-ref.o
OBJ_TEST_LA_REF  = ./build/listaarrayref-test.o
OBJ_DYLIB_LA_REF = build/listaarrayref-dylib.o
EXE_TEST_LA_REF  = bin/tests/ut-listaarrayref
EXE_DYLIB_LA_REF = bin/shared/liblaref.so

all-lista-array-ref: obj-lista-array-ref lib-lista-array-ref \
	test-lista-array-ref

obj-lista-array-ref:
	@$(CLANG) -O3 -Oz -I$(HEADERS) -Wall -c -o $(OBJ_LA_REF) $(SRC_LA_REF)
	@echo "Gerou o arquivo objeto 'lista-array-ref.o', em 'build'."

lib-lista-array-ref:
	@$(CLANG) -O3 -Os -std=gnu2x -I$(HEADERS) -fPIC \
				 -c -o $(OBJ_DYLIB_LA_REF) $(SRC_LA_REF)
	@$(CLANG) -I$(HEADERS) -shared -o $(EXE_DYLIB_LA_REF) $(OBJ_DYLIB_LA_REF)
	@echo "Biblioteca compartilhada 'liblaref.so' compilada."

test-lista-array-ref:
	@$(CC) -I$(HEADERS) -O0 -g3 -Wall -Werror \
		-D_ALOCACAO_E_DESALOCACAO -D__unit_tests__ -D_TO_STRING \
		-c -o $(OBJ_TEST_LA_REF) $(SRC_LA_REF)
	@echo "Objeto 'listarrayref-test.o' compilado."
	@$(CC) -I$(HEADERS) -o $(EXE_TEST_LA_REF) $(OBJ_TEST_LA_REF) \
		build/primitivos.o \
		-Lbin/static -lbasico -lm -lcomputa
	@echo "Teste 'ut-listaarrayref' compilado."

clean-lista-array-ref:
	@rm -fv $(OBJ_TEST_LA_REF) $(OBJ_LA_REF) $(EXE_TEST_LA_REF) \
				$(EXE_DYLIB_LA_REF) $(OBJ_DYLIB_LA_REF)

# === === ===  === === === === === === === === === === === === === === ====
# 						 	Modulo Pilha-Ligada Referência
# === === ===  === === === === === === === === === === === === === === ====
EXE_PL 	 	 = bin/tests/ut-pilhaligadaref
DEPS_PL 	 	 = $(TESTADOR_STLIB)
BUILD_PL_REF = build/pilhaligadaref-test.o
SRC_PL_REF 	 = src/estrutura-de-dados/pilhaligada_ref.c

all-pilha-ligada-ref: obj-pilha-ligada-ref lib-pilha-ligada-ref test-pilha-ligada-ref

obj-pilha-ligada-ref:
	@$(CLANG) -O3 -Oz -std=c2x -I include/ -Wall \
		-c -o build/pilha-ligada-ref.o $(SRC_PL_REF)
	@echo "Gerou o arquivo objeto 'pilhaligada_ref.o', em 'build'."

lib-pilha-ligada-ref:
	@$(CLANG) -std=gnu2x -I$(HEADERS) -fPIC -Wall -O3 -Oz \
		-c -o build/pilhaligadaref-lib.o $(SRC_PL_REF)
	@$(CLANG) -std=gnu2x -I$(HEADERS) -shared \
		-o bin/shared/libplref.so build/pilhaligadaref-lib.o
	@echo "Biblioteca compartilhada 'libplref.so' compilada."

test-pilha-ligada-ref:
	@$(CLANG) -D__debug__ -D__unit_tests__ -I./include -Wall \
		-c -o $(BUILD_PL_REF) $(SRC_PL_REF)
	echo "Compilado objeto 'pilhaligadaref' de teste."
	@$(CLANG) -Iinclude/ -O0 -o $(EXE_PL) $(BUILD_PL_REF) build/primitivos.o -lm $(DEPS_PL)
	@echo "Teste 'ut-pilhaligadaref' compilado."

clean-pilha-ligada-ref:
	@rm -v -f $(EXE_PL) $(BUILD_PL_REF) bin/shared/libplref.so \
		build/pilha-ligada-ref.o bin/static/libplref.a

# === === ===  === === === === === === === === === === === === === === ====
# 						 	Modulo Fila-Array Referência
# === === ===  === === === === === === === === === === === === === === ====
SRC_FA_REF 		= src/estrutura-de-dados/filaarray_ref.c
EXE_FA_REF 		= bin/tests/ut_fila_array_ref
BUILD_FA_REF	= build/fila-array-ref.o
COMPILA_FA_REF = -D_UT_FILA_ARRAY -DALOCACAO_E_DEALOCACAO \
					  -D_REDIMENSIONAMENTO
DEPS_FA_REF 	= $(TESTADOR) -laleatorio

all-fila-array-ref: obj-fila-array-ref lib-fila-array-ref \
	test-fila-array-ref

obj-fila-array-ref:
	@$(CLANG) -O3 -Oz -I include/ -Wall -c -o build/fila-array-ref.o \
		src/estrutura-de-dados/filaarray_ref.c
	@echo "Gerou o arquivo objeto 'fila-array-ref.o', em 'build'."

lib-fila-array-ref:
	@$(CLANG) -std=gnu2x -I include/ -shared -fPIC -Wall \
		-o bin/shared/libfaref.so build/fila-array-ref.o
	@echo "Biblioteca compartilhada 'libfaref.so' compilada."
	@ar crs bin/static/libfaref.a build/fila-array-ref.o
	@echo "Biblioteca estática 'libfaref.a' compilada."

test-fila-array-ref:
	@$(CC) -O0 -Iinclude -Wall -Werror $(COMPILA_FA_REF) \
		-c -o $(BUILD_FA_REF) $(SRC_FA_REF)
	@$(CC) -Iinclude -o $(EXE_FA_REF) $(BUILD_FA_REF) $(DEPS_FA_REF)
	@echo "Teste 'ut_fila_array_ref' compilado com sucesso."

clean-fila-array-ref:
	@rm -v -f $(EXE_FA_REF) $(BUILD_FA_REF) bin/shared/libfaref.so \
		build/fila-array-ref.o bin/static/libfaref.a

# === === ===  === === === === === === === === === === === === === === ====
# 						 	Modulo Lista-Posicional Referência(dev)
# === === ===  === === === === === === === === === === === === === === ====
SRC_LP_REF = src/estrutura-de-dados/listaposicional_ref.c
EXE_LP_REF = bin/tests/ut_lista_posicional
BUILD_LP_REF = build/lista-posicional-ref.o
DEPS_LP_REF = -L bin/static -lteste -ltempo -llegivel -lm -lterminal

all-lista-posicional-ref: obj-lista-posicional-ref \
	lib-lista-posicional-ref test-lista-posicional-ref

test-lista-posicional-ref:
	$(CLANG) -Iinclude -D_UT_LISTA_POSICIONAL -Wall -Werror -O0 \
		-c -o $(BUILD_LP_REF) $(SRC_LP_REF)
	$(CLANG) -Iinclude -o $(EXE_LP_REF) $(BUILD_LP_REF) $(DEPS_LP_REF)

obj-lista-posicional-ref:
	@$(CLANG) -O3 -Oz -I include/ -Wall -c -o build/lista-posicional-ref.o \
		src/estrutura-de-dados/listaposicional_ref.c
	@echo "Gerou o arquivo objeto 'lista-posicional-ref.o', em 'build'."

lib-lista-posicional-ref:
	@$(CLANG) -std=gnu2x -I include/ -shared -fPIC -Wall \
		-o bin/shared/liblpref.so build/lista-posicional-ref.o
	@echo "Biblioteca compartilhada 'liblpref.so' compilada."
	@ar crs bin/static/liblpref.a build/lista-posicional-ref.o
	@echo "Biblioteca estática 'liblpref.a' compilada."

clean-lista-posicional-ref:
	@rm -v -f $(EXE_LP_REF) $(BUILD_LP_REF) bin/shared/liblpref.so \
		build/lista-posicional-ref.o bin/static/liblpref.a

# === === ===  === === === === === === === === === === === === === === ====
# 						 	Modulo Fila-Circular Referência
# === === ===  === === === === === === === === === === === === === === ====
SRC_FC_REF			= src/estrutura-de-dados/filacircular_ref.c
OBJ_FC_REF			= build/filacircularref.o
OBJ_DYLIB_FC_REF	= build/filacircularref-dylib.o
OBJ_TEST_FC_REF	= build/filacircularref-test.o
EXE_TEST_FC_REF	= bin/tests/ut-filacirularref
EXE_DYLIB_FC_REF	= bin/shared/libfcref.so

all-fila-circular-ref: obj-fila-circular-ref lib-fila-circular-ref \
	test-fila-circular-ref

obj-fila-circular-ref:
	@$(CLANG) -O3 -Oz -I$(HEADERS) -Wall -Werror \
		-c -o $(OBJ_FC_REF) $(SRC_FC_REF)
	@echo "Gerou o arquivo objeto 'fila-circular-ref.o', em 'build'."

test-fila-circular-ref:
	@$(CLANG) -O0 -I$(HEADERS) -Wall -Werror \
			-D__unit_tests__ -D__debug__ \
			-c -o $(OBJ_TEST_FC_REF) $(SRC_FC_REF)
	@$(CLANG) -I$(HEADERS) \
			-o $(EXE_TEST_FC_REF) $(OBJ_TEST_FC_REF) $(TESTADOR_STLIB)
	@echo "Teste 'ut-filacircularref' compilado com sucesso."

lib-fila-circular-ref:
	@$(CLANG) -O3 -Oz -std=gnu2x -I$(HEADERS) -fPIC -Wall -Werror \
		-c -o $(OBJ_DYLIB_FC_REF) $(SRC_FC_REF)
	@$(CLANG) -I$(HEADERS) -shared -o $(EXE_DYLIB_FC_REF) $(OBJ_DYLIB_FC_REF)
	@echo "Biblioteca compartilhada 'libfcref.so' compilada."

clean-fila-circular-ref:
	@rm -v -f $(OBJ_FC_REF) $(OBJ_TEST_FC_REF) $(OBJ_DYLIB_FC_REF) \
				 $(EXE_DYLIB_FC_REF) $(EXE_TEST_FC_REF)

# === === ===  === === === === === === === === === === === === === === ====
# 						 	Modulo Fila-Ligada Referência
# === === ===  === === === === === === === === === === === === === === ====
SRC_FL_REF   = src/estrutura-de-dados/filaligada_ref.c
OBJ_FL_REF 	 = build/fila-ligada-ref.o
EXE_FL_REF 	 = bin/tests/ut_fila_ligada_ref
DYLIB_FL_REF = bin/shared/libflref.so
STLIB_FL_REF = bin/static/libflref.a

all-fila-ligada-ref: obj-fila-ligada-ref lib-fila-ligada-ref \
	test-fila-ligada-ref

obj-fila-ligada-ref:
	@$(CLANG) -O3 -Oz -I$(HEADERS) -Wall -c -o $(OBJ_FL_REF) $(SRC_FL_REF)
	@echo "Gerou o arquivo objeto 'filaligada_ref.o', em 'build'."

lib-fila-ligada-ref: obj-fila-ligada-ref
	@$(CLANG) -std=gnu2x -I$(HEADERS) -shared -fPIC -Wall \
		-o $(DYLIB_FL_REF) $(OBJ_FL_REF)
	@echo "Biblioteca compartilhada 'libflref.so' compilada."
	@ar crs $(STLIB_FL_REF) $(OBJ_FL_REF)
	@echo "Biblioteca estática 'libflref.a' compilada."

test-fila-ligada-ref:
	@$(CLANG) -Wall -Wextra -Iinclude/ -D__UT_FILA_LIGADA_REF__ \
		-Wno-unused-parameter \
		-o $(EXE_FL_REF) $(SRC_FL_REF)
	@echo "Teste de 'fila-ligada-ref' compilada."

run-fila-ligada-ref:
	@echo "Execução dos testes unitários de 'fila-ligada(ref)' ..."
	@bin/tests/ut_fila_ligada_ref

# === === ===  === === === === === === === === === === === === === === ====
# 						 	Modulo Deque-Ligada Referência
# === === ===  === === === === === === === === === === === === === === ====
obj-deque-ligada-ref:
	@$(CLANG) -O3 -Oz -I include/ -Wall -c \
		-o build/deque-ligada-ref.o \
		src/estrutura-de-dados/dequeligada_ref.c
	@echo "Gerou o arquivo objeto 'dequeligada_ref.o', em 'build'."

test-deque-ligada-ref:
	@$(CLANG) -O0 -Wall -Wextra -I$(HEADERS) -DUT_DEQUE_LIGADA \
		-c -o build/deque-ligada-ref-teste.o \
				src/estrutura-de-dados/dequeligada_ref.c
	@$(CLANG) \
		-o bin/tests/ut_dequeligada_ref build/deque-ligada-ref-teste.o \
			-Lbin/shared/ -lteste -laleatorio
	@echo "Teste de 'fila-ligada-ref' compilada."

# === === ===  === === === === === === === === === === === === === === ====
# 						 	Modulo Pilha-Array (Referência)
# === === ===  === === === === === === === === === === === === === === ====
test-pilha-array:
	gcc -I./include -ggdb -O0 -D__unit_tests__ \
		-c -o build/pilhaarray-test.o \
				src/estrutura-de-dados/pilhaarray.c
	gcc -I./include -o bin/tests/ut-pilhaarray build/pilhaarray-test.o build/primitivos.o \
		-Lbin/static -lbasico -lm	

# === === ===  === === === === === === === === === === === === === === ====
# 						 	Modulo Árvore-Ligada
# === === ===  === === === === === === === === === === === === === === ====
obj-arvore-ligada:
	@$(CLANG) -O3 -Oz -I include/ -Wall -c \
		-o build/arvore-ligada.o \
		src/estrutura-de-dados/arvoreligada.c
	@echo "Gerou o arquivo objeto 'arvoreligada.o', em 'build'."

test-arvore-ligada:
	@gcc -std=c11 -I./include -ggdb -O0 -D__debug__ -D__unit_tests__ \
		-Winfinite-recursion -Wall \
		-c -o build/arvoreligada-test.o \
				src/estrutura-de-dados/arvoreligada.c
	@echo "Objeto do teste de arvore-ligada compilado em 'build'."
	@gcc -I./include \
		-o bin/tests/ut-arvoreligada \
			build/arvoreligada-test.o build/primitivos.o \
		-Lbin/static -lbasico -lm	
	@echo "Testes unitários de árvore-ligada compilado em 'bin/tests'."
# === === ===  === === === === === === === === === === === === === === ====
# 						 	Extendendo Código para Python
# === === ===  === === === === === === === === === === === === === === ====
PY_HEADERS = /usr/include/python3.12
PY_LIB = /usr/bin

interpola-debug:
	@$(CLANG) -g -I$(PY_HEADERS) -I./include/ -shared \
				 -o bin/interpola.so src/interpola.c \
					 build/aleatorio.o build/terminal-dylib.o \
					 build/impressao-dylib.o build/listaarrayref-dylib.o \
		-L$(PY_LIB) -lpython3.12
	@echo "Compilado interpola.so em 'bin'."

# === === ===  === === === === === === === === === === === === === === ===
#
#						Compilação dos Testes Integrais
#
# === === ===  === === === === === === === === === === === === === === ===
it-tempo-para-preencher-arvore-com-milhoes:
	#$(CLANG) -I./include -O0 -fsanitize=address -g -ggdb 
	$(CLANG) -I./include -O0 -ggdb \
		-o bin/tests/$@ \
			tests/tempo_para_preencher_arvore_com_milhoes.c \
			build/arvore-ligada.o \
		-Lbin/static -lcomputa -lcolecoes -lvisualiza -lm

it-preenchendo-arvore-binaria-com-alfabeto:
	$(CLANG) -I ./tests/adjunct -I./include -O0 -ggdb \
		-o bin/tests/it-preenchendo-arvore-binaria-com-alfabeto \
			tests/preenchendo_arvore_binaria_com_alfabeto.c \
			tests/adjunct/reveste-arvore.c \
			tests/adjunct/captura-stdout.c \
			tests/adjunct/matrix.c \
			build/arvore-ligada.o \
		-Lbin/static -lcomputa -lcolecoes

it-algoritmo-de-trimming-via-pilha:
	gcc -I./include -O0 -ggdb -o bin/tests/$@ -Wall \
		tests/algoritmo_de_trimming_via_pilha.c build/primitivos.o \
	-Lbin/static -lcolecoes

compila-testes-integrais: \
	constroi-raiz \
	fatorizacao-com-hashtable \
	testando-todos-objetos-gerados \
	distribuicao-de-numeros-gerados-randomicamente \
	usando-iteradores-de-cada-colecao \
	frequencia-de-letras-do-dicionario

it-fatorizacao-com-hashtable:
	$(CLANG) -O0 -I include/ -Wall \
		tests/fatorizacao_com_hashtable.c build/primitivos.o \
		-o bin/tests/it-fatorizacao-com-hashtable \
		-L bin/shared -lhtref -lmemoria

testando-todos-objetos-gerados:
	$(CLANG) -O0 -I include/ -Wall \
		-o bin/tests/it_testando_todos_objetos_gerados \
		tests/testando_todos_objetos_gerados.c \
		-L bin/shared -ltempo -lprogresso -laleatorio -llegivel -lponto -lm


distribuicao-de-numeros-gerados-randomicamente:
	$(CLANG) -O0 -std=gnu2x -I include/ -Wall \
		-D_DESTRUICAO_HT \
		-o bin/tests/it_distruibacao_de_numeros_gerados_randomicamente \
		tests/distribuicao_de_numeros_gerados_randomicamente.c \
		-L bin/shared -lprogresso -laleatorio -lhtref -lm

usando-iteradores-de-cada-colecao:
	$(CLANG) -std=gnu2x -I include/ -O0 -Wall \
		-o bin/tests/it-usando-iteradores-de-cada-colecao \
		tests/usando_iteradores_de_cada_colecao.c \
		-L bin/static -lcolecoes -lm -lcomputa

it-frequencia-de-letras-do-dicionario: lib-aleatorio
	$(CLANG) -O0 -std=gnu2x -I$(HEADERS) \
		-o bin/tests/it-frequencia-de-letras-do-dicionario \
		tests/frequencia_de_letras_do_dicionario.c \
		build/primitivos.o build/aleatorio.o \
		-L./bin/shared -lhtref -lplref -lprogresso -lmemoria

processo-de-desalocacao:
	@$(CC) -O0 -std=gnu2x -I include/ -Wall \
	-o bin/tests/it_processo_de_desalocacao tests/processo_de_desalocacao.c \
	-L bin/shared -lteste -ltempo -llegivel -lterminal \
		-lprogresso -lplref -lfcref -laleatorio -lm

permutacoes-com-info:
	$(CC) -g -std=gnu2x -Iinclude/ -Wall \
		-o bin/tests/it_permutacoes_com_info testes/permutacoes_com_info.c \
		$(TESTADOR) -limpressao -lterminal -lmemoria -lcombinatoria -lflref
