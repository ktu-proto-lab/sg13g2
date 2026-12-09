v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 1690 -590 1690 -580 {lab=vo}
N 1510 -590 1690 -590 {lab=vo}
N 1510 -590 1510 -580 {lab=vo}
N 1330 -590 1510 -590 {lab=vo}
N 1330 -590 1330 -580 {lab=vo}
N 1160 -590 1330 -590 {lab=vo}
N 1160 -590 1160 -580 {lab=vo}
N 990 -590 1160 -590 {lab=vo}
N 990 -590 990 -580 {lab=vo}
N 820 -590 990 -590 {lab=vo}
N 820 -590 820 -580 {lab=vo}
N 650 -590 820 -590 {lab=vo}
N 650 -590 650 -580 {lab=vo}
N 470 -590 650 -590 {lab=vo}
N 470 -590 470 -580 {lab=vo}
N 1690 -590 1740 -590 {lab=vo}
N 1690 -520 1690 -490 {lab=vref}
N 1510 -520 1510 -490 {lab=C1}
N 1330 -520 1330 -490 {lab=C2}
N 1160 -520 1160 -490 {lab=C3}
N 990 -520 990 -490 {lab=C4}
N 820 -520 820 -490 {lab=C5}
N 650 -520 650 -490 {lab=C6}
N 470 -520 470 -490 {lab=C7}
N 290 -590 470 -590 {lab=vo}
N 80 -590 110 -590 {lab=vin}
N 290 -520 290 -490 {lab=C_MSB}
N 290 -590 290 -580 {lab=vo}
N 170 -590 290 -590 {lab=vo}
C {sg13g2_pr/cap_cmim.sym} 1690 -550 0 0 {name=C1
model=cap_cmim
w=5.71e-6
l=5.71e-6
m=1
spiceprefix=X}
C {sg13g2_pr/cap_cmim.sym} 1510 -550 0 0 {name=C2
model=cap_cmim
w=5.71e-6
l=5.71e-6
m=1
spiceprefix=X}
C {sg13g2_pr/cap_cmim.sym} 1330 -550 0 0 {name=C3
model=cap_cmim
w=5.71e-6
l=5.71e-6
m=2
spiceprefix=X}
C {sg13g2_pr/cap_cmim.sym} 1160 -550 0 0 {name=C4
model=cap_cmim
w=5.71e-6
l=5.71e-6
m=4
spiceprefix=X}
C {sg13g2_pr/cap_cmim.sym} 990 -550 0 0 {name=C5
model=cap_cmim
w=5.71e-6
l=5.71e-6
m=8
spiceprefix=X}
C {sg13g2_pr/cap_cmim.sym} 820 -550 0 0 {name=C6
model=cap_cmim
w=5.71e-6
l=5.71e-6
m=16
spiceprefix=X}
C {sg13g2_pr/cap_cmim.sym} 650 -550 0 0 {name=C7
model=cap_cmim
w=5.71e-6
l=5.71e-6
m=32
spiceprefix=X}
C {sg13g2_pr/cap_cmim.sym} 470 -550 0 0 {name=C8
model=cap_cmim
w=5.71e-6
l=5.71e-6
m=64
spiceprefix=X}
C {iopin.sym} 1740 -590 0 0 {name=p1 lab=vo}
C {iopin.sym} 1690 -490 2 0 {name=p2 lab=vref}
C {iopin.sym} 1510 -490 2 0 {name=p3 lab=C1}
C {iopin.sym} 1330 -490 2 0 {name=p4 lab=C2}
C {iopin.sym} 1160 -490 2 0 {name=p5 lab=C3}
C {iopin.sym} 990 -490 2 0 {name=p6 lab=C4}
C {iopin.sym} 820 -490 2 0 {name=p7 lab=C5}
C {iopin.sym} 650 -490 2 0 {name=p8 lab=C6}
C {iopin.sym} 470 -490 2 0 {name=p9 lab=C7}
C {res.sym} 140 -590 3 0 {name=R1
value=1
footprint=1206
device=resistor
m=1}
C {iopin.sym} 80 -590 2 0 {name=p10 lab=vin}
C {sg13g2_pr/cap_cmim.sym} 290 -550 0 0 {name=C9
model=cap_cmim
w=5.71e-6
l=5.71e-6
m=128
spiceprefix=X}
C {iopin.sym} 290 -490 2 0 {name=p11 lab=C_MSB}
