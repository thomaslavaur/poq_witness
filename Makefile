CC=g++
CFLAGS=-std=c++11 -O3 -I.
DEPS_HPP = circom.hpp calcwit.hpp fr.hpp
DEPS_O = main.o calcwit.o fr.o fr_asm.o
DEPS_BATCH_O = batch_poq.o calcwit.o fr.o fr_asm.o

ifeq ($(shell uname),Darwin)
	NASM=nasm -fmacho64 --prefix _
endif
ifeq ($(shell uname),Linux)
	NASM=nasm -felf64
endif
	
all: poq batch_poq
	
%.o: %.cpp $(DEPS_HPP)
	$(CC) -c $< $(CFLAGS)

fr_asm.o: fr.asm
	$(NASM) fr.asm -o fr_asm.o
	
poq: $(DEPS_O) poq.o
	$(CC) -o poq $(DEPS_O) poq.o -lgmp 

batch_poq: $(DEPS_BATCH_O) poq.o
	$(CC) -o batch_poq $(DEPS_BATCH_O) poq.o -lgmp
