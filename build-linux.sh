#!/bin/bash

mkdir -p bin
nasm -f bin src/midiplay.asm -o bin/MIDIPLAY.BIN
