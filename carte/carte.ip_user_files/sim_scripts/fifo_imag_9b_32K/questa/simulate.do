onbreak {quit -f}
onerror {quit -f}

vsim -lib xil_defaultlib fifo_imag_9b_32K_opt

set NumericStdNoWarnings 1
set StdArithNoWarnings 1

do {wave.do}

view wave
view structure
view signals

do {fifo_imag_9b_32K.udo}

run -all

quit -force
