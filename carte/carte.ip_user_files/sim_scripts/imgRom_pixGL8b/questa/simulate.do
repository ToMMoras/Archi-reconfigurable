onbreak {quit -f}
onerror {quit -f}

vsim -lib xil_defaultlib imgRom_pixGL8b_opt

set NumericStdNoWarnings 1
set StdArithNoWarnings 1

do {wave.do}

view wave
view structure
view signals

do {imgRom_pixGL8b.udo}

run -all

quit -force
