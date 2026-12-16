onbreak {quit -force}
onerror {quit -force}

asim +access +r +m+fifo_imag_9b_32K -L xpm -L fifo_generator_v13_2_6 -L xil_defaultlib -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.fifo_imag_9b_32K xil_defaultlib.glbl

set NumericStdNoWarnings 1
set StdArithNoWarnings 1

do {wave.do}

view wave
view structure

do {fifo_imag_9b_32K.udo}

run -all

endsim

quit -force
