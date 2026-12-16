#!/bin/bash

cd testcode
make clean
cd ..

# movetotrash if it exists, otherwise delete
if command -v movetotrash > /dev/null; then
    movetotrash altera_mf_ver/ modelsim.ini transcript work/ result.wlf test.lst *.ver sram.mif vsim.wlf
else
    rm -rf altera_mf_ver/ modelsim.ini transcript work/ result.wlf test.lst *.ver sram.mif vsim.wlf
fi
