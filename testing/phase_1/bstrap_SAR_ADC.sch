v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
B 2 2850 -2210 3650 -1810 {flags=graph
y1=-0.20617142
ypos1=0
ypos2=2
divy=5
subdivy=4
unity=1
x2=4.1359336e-06
divx=5
subdivx=4
xlabmag=1.0
ylabmag=1.0
node="cdac_v+
cdac_v-"
color="12 5"
dataset=-1
unitx=1
logx=0
logy=0
x1=3.4303257e-06
y2=0.89339711}
B 2 2850 -1800 3650 -1400 {flags=graph
y1=-0.48770447
ypos1=0
ypos2=2
divy=5
subdivy=4
unity=1
x2=4.1359336e-06
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
dataset=-1
unitx=1
logx=0
logy=0
x1=3.4303257e-06
color="12 7"
node="clk_comp
clk_samp"
y2=1.8055311}
B 2 2860 -2700 3660 -2300 {flags=graph
y1=-0.5
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x2=4.1359336e-06
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
node=vin_neg
color=12
dataset=-1
unitx=1
logx=0
logy=0
y2=1.1
x1=3.4303257e-06}
B 2 2000 -2700 2800 -2300 {flags=graph
y1=1.3
ypos1=0
ypos2=2
divy=5
subdivy=4
unity=1
x2=4.1359336e-06
divx=5
subdivx=4
xlabmag=1.0
ylabmag=1.0
node="vin_pos
bias"
color="4 5"
dataset=-1
unitx=1
logx=0
logy=0
y2=1.5
x1=3.4303257e-06}
B 2 4620 -2500 5420 -2100 {flags=graph
y1=0
ypos1=-0.065
ypos2=1.235
divy=5
subdivy=4
unity=1
x2=4.1359336e-06
divx=5
subdivx=4
xlabmag=1.0
ylabmag=1.0
dataset=-1
unitx=1
logx=0
logy=0
x1=3.4303257e-06
y2=1.3
color="4 5 6 7 8 9 10 11"
node="d0
d1
d2
d3
d4
d5
d6
d7"
digital=1}
B 2 2850 -520 3650 -120 {flags=graph
ypos1=-0.23312923
ypos2=1.0668708
subdivy=4
unity=1
divx=5
subdivx=4
xlabmag=1.0
ylabmag=1.0
dataset=-1
unitx=1
logx=0
logy=0
x1=3.4303257e-06
digital=1
color="12 12"
node="op
om"
x2=4.1359336e-06
y2=4
divy=5}
B 2 3820 -1360 4620 -960 {flags=graph
y1=0
ypos1=0.065
ypos2=1.365
divy=5
subdivy=4
unity=1
x2=4.1359336e-06
divx=5
subdivx=4
xlabmag=1.0
ylabmag=1.0
dataset=-1
unitx=1
logx=0
logy=0
x1=3.4303257e-06
y2=1.3
digital=1
color="4 5 6 7 8 9 10 4"
node="bn1
bn2
bn3
bn4
bn5
bn6
bn7
bn_msb"}
B 2 2850 -1390 3650 -990 {flags=graph
y1=0
ypos1=0
ypos2=1.3
divy=5
subdivy=4
unity=1
x2=4.1359336e-06
divx=5
subdivx=4
xlabmag=1.0
ylabmag=1.0
dataset=-1
unitx=1
logx=0
logy=0
x1=3.4303257e-06
y2=1.3
digital=1
color="4 5 6 7 8 9 10 11"
node="b1
b2
b3
b4
b5
b6
b7
b_msb"}
B 2 2850 -960 3650 -560 {flags=graph
y1=-0.4
ypos1=0
ypos2=2
divy=5
subdivy=4
unity=1
x2=4.1359336e-06
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
dataset=-1
unitx=1
logx=0
logy=0
x1=3.4303257e-06
color="4 5"
node="clk_algo
clk_samp"
y2=1.6}
B 2 3740 -960 4540 -560 {flags=graph
ypos2=4
subdivy=4
unity=1
divx=5
subdivx=4
xlabmag=1.0
ylabmag=1.0
dataset=-1
unitx=1
logx=0
logy=0
x1=3.4303257e-06
digital=0
x2=4.1359336e-06
divy=5
y1=1.2
y2=2.2
color=4
node=vdd}
B 2 3740 -520 4540 -120 {flags=graph
ypos2=4
subdivy=4
unity=1
divx=5
subdivx=4
xlabmag=1.0
ylabmag=1.0
dataset=-1
unitx=1
logx=0
logy=0
x1=3.4303257e-06
digital=0
x2=4.1359336e-06
divy=5
color=12
node=comp_diff
y1=-0.8711663
y2=1.6171537}
B 2 3960 -1870 4760 -1470 {flags=graph
y1=0.26
ypos1=-0.065
ypos2=1.235
divy=5
subdivy=4
unity=1
x2=4.1359336e-06
divx=5
subdivx=4
xlabmag=1.0
ylabmag=1.0
dataset=-1
unitx=1
logx=0
logy=0
x1=3.4303257e-06
y2=1.56
digital=0
color=7
node=clk_samp}
N 1270 -930 1320 -930 {lab=#net1}
N 1180 -930 1210 -930 {lab=clk_algo}
N 1270 -910 1320 -910 {lab=#net2}
N 1180 -910 1210 -910 {lab=Op}
N 1270 -890 1320 -890 {lab=#net3}
N 1180 -890 1210 -890 {lab=VDDL}
N 1270 -870 1320 -870 {lab=#net4}
N 1180 -870 1210 -870 {lab=Om}
N 1270 -850 1320 -850 {lab=#net5}
N 1180 -850 1210 -850 {lab=clk_samp}
N 1480 -1120 1520 -1120 {lab=#net6}
N 1580 -1120 1700 -1120 {lab=B1}
N 1480 -1100 1520 -1100 {lab=#net7}
N 1580 -1100 1700 -1100 {lab=B2}
N 1480 -1080 1520 -1080 {lab=#net8}
N 1580 -1080 1700 -1080 {lab=B3}
N 1480 -1060 1520 -1060 {lab=#net9}
N 1580 -1060 1700 -1060 {lab=B4}
N 1480 -1040 1520 -1040 {lab=#net10}
N 1580 -1040 1700 -1040 {lab=B5}
N 1480 -1020 1520 -1020 {lab=#net11}
N 1580 -1020 1700 -1020 {lab=B6}
N 1480 -980 1520 -980 {lab=#net12}
N 1580 -980 1700 -980 {lab=B_MSB}
N 1480 -960 1520 -960 {lab=#net13}
N 1580 -960 1700 -960 {lab=BN1}
N 1480 -940 1520 -940 {lab=#net14}
N 1580 -940 1700 -940 {lab=BN2}
N 1480 -920 1520 -920 {lab=#net15}
N 1580 -920 1700 -920 {lab=BN3}
N 1480 -900 1520 -900 {lab=#net16}
N 1580 -900 1700 -900 {lab=BN4}
N 1480 -880 1520 -880 {lab=#net17}
N 1580 -880 1700 -880 {lab=BN5}
N 1480 -860 1520 -860 {lab=#net18}
N 1580 -860 1700 -860 {lab=BN6}
N 1480 -820 1520 -820 {lab=#net19}
N 1580 -820 1700 -820 {lab=BN_MSB}
N 1480 -780 1520 -780 {lab=#net20}
N 1580 -780 1700 -780 {lab=D6}
N 1480 -760 1520 -760 {lab=#net21}
N 1580 -760 1700 -760 {lab=D5}
N 1480 -740 1520 -740 {lab=#net22}
N 1580 -740 1700 -740 {lab=D4}
N 1480 -720 1520 -720 {lab=#net23}
N 1580 -720 1700 -720 {lab=D3}
N 1480 -700 1520 -700 {lab=#net24}
N 1580 -700 1700 -700 {lab=D2}
N 1480 -680 1520 -680 {lab=#net25}
N 1580 -680 1700 -680 {lab=D1}
N 1480 -660 1520 -660 {lab=#net26}
N 1580 -660 1700 -660 {lab=D0}
N 1790 -1630 2100 -1630 {lab=CDAC_v-}
N 1790 -1750 2100 -1750 {lab=CDAC_v+}
N 2010 -1690 2100 -1690 {lab=bias}
N 2180 -1830 2180 -1790 {lab=VDDL}
N 2180 -1590 2180 -1560 {lab=GND}
N 2230 -1610 2230 -1570 {lab=clk_comp}
N 2380 -1680 2430 -1680 {lab=Om}
N 2380 -1700 2430 -1700 {lab=Op}
N 1330 -1590 1330 -1570 {lab=GND}
N 1330 -1610 1390 -1610 {lab=vin_neg}
N 1750 -1840 1750 -1810 {lab=VDDL}
N 1690 -1870 1690 -1810 {lab=#net27}
N 1660 -1870 1660 -1810 {lab=#net28}
N 1630 -1870 1630 -1810 {lab=#net29}
N 1600 -1870 1600 -1810 {lab=#net30}
N 1570 -1870 1570 -1810 {lab=#net31}
N 1540 -1870 1540 -1810 {lab=#net32}
N 1510 -1870 1510 -1810 {lab=#net33}
N 1510 -1570 1510 -1510 {lab=#net34}
N 1540 -1570 1540 -1510 {lab=#net35}
N 1570 -1570 1570 -1510 {lab=#net36}
N 1600 -1570 1600 -1510 {lab=#net37}
N 1630 -1570 1630 -1510 {lab=#net38}
N 1660 -1570 1660 -1510 {lab=#net39}
N 1690 -1570 1690 -1510 {lab=#net40}
N 1750 -1870 1750 -1840 {lab=VDDL}
N 1760 -2000 1780 -2000 {lab=VDDL}
N 1780 -2000 1780 -1840 {lab=VDDL}
N 1760 -1380 1780 -1380 {lab=VDDL}
N 1780 -1540 1780 -1380 {lab=VDDL}
N 1750 -1540 1780 -1540 {lab=VDDL}
N 1750 -1540 1750 -1510 {lab=VDDL}
N 1740 -1390 1740 -1360 {lab=GND}
N 1720 -1390 1720 -1360 {lab=BN1}
N 1690 -1390 1690 -1360 {lab=BN2}
N 1660 -1390 1660 -1360 {lab=BN3}
N 1630 -1390 1630 -1360 {lab=BN4}
N 1600 -1390 1600 -1360 {lab=BN5}
N 1570 -1390 1570 -1360 {lab=BN6}
N 1510 -1390 1510 -1360 {lab=BN_MSB}
N 1740 -2020 1740 -1990 {lab=GND}
N 1720 -2020 1720 -1990 {lab=B1}
N 1690 -2020 1690 -1990 {lab=B2}
N 1660 -2020 1660 -1990 {lab=B3}
N 1630 -2020 1630 -1990 {lab=B4}
N 1600 -2020 1600 -1990 {lab=B5}
N 1570 -2020 1570 -1990 {lab=B6}
N 1540 -2020 1540 -1990 {lab=B7}
N 250 -2220 250 -2200 {lab=GND}
N 250 -2300 250 -2280 {lab=VDDL}
N 360 -2220 360 -2200 {lab=GND}
N 360 -2300 360 -2280 {lab=clk_comp}
N 250 -2360 250 -2340 {lab=GND}
N 250 -2440 250 -2420 {lab=bias}
N 360 -2360 360 -2340 {lab=GND}
N 360 -2440 360 -2420 {lab=clk_samp}
N 220 -1910 220 -1890 {lab=GND}
N 220 -1990 220 -1970 {lab=vin_neg}
N 360 -2070 360 -2050 {lab=GND}
N 360 -2150 360 -2130 {lab=dac_clk}
N 220 -2140 220 -2120 {lab=vin_pos}
N 1230 -2490 1230 -2480 {lab=GND}
N 1230 -2710 1230 -2670 {lab=VDDL}
N 1120 -2620 1140 -2620 {lab=Op}
N 1120 -2560 1140 -2560 {lab=Om}
N 1230 -2490 1400 -2490 {lab=GND}
N 1230 -2510 1230 -2490 {lab=GND}
N 1400 -2510 1400 -2490 {lab=GND}
N 1400 -2590 1400 -2570 {lab=clk_algo}
N 1400 -2590 1430 -2590 {lab=clk_algo}
N 1750 -1570 1750 -1540 {lab=VDDL}
N 1760 -1390 1760 -1380 {lab=VDDL}
N 1540 -1390 1540 -1360 {lab=BN7}
N 1750 -1840 1780 -1840 {lab=VDDL}
N 1760 -2000 1760 -1990 {lab=VDDL}
N 1510 -2020 1510 -1990 {lab=B_MSB}
N 1580 -1000 1700 -1000 {lab=B7}
N 1580 -800 1700 -800 {lab=D7}
N 1580 -840 1700 -840 {lab=BN7}
N 1720 -1870 1720 -1810 {lab=#net41}
N 1720 -1570 1720 -1510 {lab=#net42}
N 1480 -1000 1520 -1000 {lab=#net43}
N 1480 -800 1520 -800 {lab=#net44}
N 1480 -840 1520 -840 {lab=#net45}
N 1330 -1750 1470 -1750 {lab=#net46}
N 1330 -1630 1470 -1630 {lab=#net47}
N 1370 -2590 1400 -2590 {lab=clk_algo}
N 220 -2060 220 -2040 {lab=GND}
N 1010 -1500 1090 -1500 {lab=#net48}
N 1090 -1590 1090 -1500 {lab=#net48}
N 810 -1610 1090 -1610 {lab=#net49}
N 810 -1610 810 -1500 {lab=#net49}
N 780 -1610 810 -1610 {lab=#net49}
N 550 -1610 580 -1610 {lab=clk_samp}
N 580 -1670 580 -1630 {lab=VDDL}
N 780 -1670 780 -1630 {lab=VDDH}
N 780 -1590 780 -1550 {lab=GND}
N 860 -1440 860 -1420 {lab=GND}
N 140 -2220 140 -2200 {lab=GND}
N 140 -2300 140 -2280 {lab=VDDH}
N 550 -1610 550 -1550 {lab=clk_samp}
N 860 -1560 880 -1560 {lab=VDDH}
N 1090 -1660 1090 -1630 {lab=VDDH}
N 1330 -1810 1330 -1790 {lab=GND}
N 1010 -1880 1090 -1880 {lab=#net50}
N 1090 -1880 1090 -1790 {lab=#net50}
N 810 -1770 1090 -1770 {lab=#net51}
N 810 -1880 810 -1770 {lab=#net51}
N 780 -1770 810 -1770 {lab=#net51}
N 550 -1770 580 -1770 {lab=clk_samp}
N 580 -1750 580 -1710 {lab=VDDL}
N 780 -1750 780 -1710 {lab=VDDH}
N 780 -1830 780 -1790 {lab=GND}
N 860 -1960 860 -1940 {lab=GND}
N 550 -1830 550 -1770 {lab=clk_samp}
N 860 -1820 880 -1820 {lab=VDDH}
N 1090 -1750 1090 -1720 {lab=VDDH}
N 1330 -1770 1390 -1770 {lab=vin_pos}
C {lab_pin.sym} 1180 -930 0 0 {name=p1 sig_type=std_logic lab=clk_algo}
C {lab_pin.sym} 1180 -910 0 0 {name=p2 sig_type=std_logic lab=Op}
C {lab_pin.sym} 1180 -870 0 0 {name=p4 sig_type=std_logic lab=Om}
C {lab_pin.sym} 1180 -850 0 0 {name=p5 sig_type=std_logic lab=clk_samp}
C {lab_pin.sym} 1700 -1120 2 0 {name=p6 sig_type=std_logic lab=B1}
C {lab_pin.sym} 1700 -1100 2 0 {name=p7 sig_type=std_logic lab=B2}
C {lab_pin.sym} 1700 -1080 2 0 {name=p8 sig_type=std_logic lab=B3}
C {lab_pin.sym} 1700 -1060 2 0 {name=p9 sig_type=std_logic lab=B4}
C {lab_pin.sym} 1700 -1040 2 0 {name=p10 sig_type=std_logic lab=B5}
C {lab_pin.sym} 1700 -1020 2 0 {name=p11 sig_type=std_logic lab=B6}
C {lab_pin.sym} 1700 -980 2 0 {name=p13 sig_type=std_logic lab=B_MSB}
C {lab_pin.sym} 1700 -960 2 0 {name=p14 sig_type=std_logic lab=BN1}
C {lab_pin.sym} 1700 -940 2 0 {name=p15 sig_type=std_logic lab=BN2}
C {lab_pin.sym} 1700 -920 2 0 {name=p16 sig_type=std_logic lab=BN3}
C {lab_pin.sym} 1700 -900 2 0 {name=p17 sig_type=std_logic lab=BN4}
C {lab_pin.sym} 1700 -880 2 0 {name=p18 sig_type=std_logic lab=BN5}
C {lab_pin.sym} 1700 -860 2 0 {name=p19 sig_type=std_logic lab=BN6}
C {lab_pin.sym} 1700 -820 2 0 {name=p21 sig_type=std_logic lab=BN_MSB}
C {iopin.sym} 1700 -780 0 0 {name=p23 lab=D6}
C {iopin.sym} 1700 -760 0 0 {name=p24 lab=D5}
C {iopin.sym} 1700 -740 0 0 {name=p25 lab=D4}
C {iopin.sym} 1700 -720 0 0 {name=p26 lab=D3}
C {iopin.sym} 1700 -700 0 0 {name=p27 lab=D2}
C {iopin.sym} 1700 -680 0 0 {name=p28 lab=D1}
C {iopin.sym} 1700 -660 0 0 {name=p29 lab=D0}
C {gnd.sym} 2180 -1560 0 0 {name=l1 lab=GND}
C {lab_pin.sym} 2230 -1570 2 0 {name=p30 sig_type=std_logic lab=clk_comp}
C {lab_pin.sym} 2430 -1680 2 0 {name=p31 sig_type=std_logic lab=Om}
C {lab_pin.sym} 2430 -1700 2 0 {name=p32 sig_type=std_logic lab=Op}
C {lab_pin.sym} 2010 -1690 0 0 {name=p34 sig_type=std_logic lab=bias}
C {lab_pin.sym} 1820 -1750 1 0 {name=p35 sig_type=std_logic lab=CDAC_v+}
C {lab_pin.sym} 1820 -1630 3 0 {name=p36 sig_type=std_logic lab=CDAC_v-}
C {gnd.sym} 1330 -1570 0 0 {name=l2 lab=GND}
C {lab_pin.sym} 550 -1550 0 1 {name=p39 sig_type=std_logic lab=clk_samp}
C {lab_pin.sym} 1390 -1770 0 1 {name=p41 sig_type=std_logic lab=vin_pos}
C {lab_pin.sym} 1390 -1610 0 1 {name=p42 sig_type=std_logic lab=vin_neg}
C {lab_pin.sym} 1720 -1360 3 0 {name=p12 sig_type=std_logic lab=BN1}
C {lab_pin.sym} 1690 -1360 3 0 {name=p20 sig_type=std_logic lab=BN2}
C {lab_pin.sym} 1660 -1360 3 0 {name=p22 sig_type=std_logic lab=BN3}
C {lab_pin.sym} 1630 -1360 3 0 {name=p43 sig_type=std_logic lab=BN4}
C {lab_pin.sym} 1600 -1360 3 0 {name=p44 sig_type=std_logic lab=BN5}
C {lab_pin.sym} 1570 -1360 3 0 {name=p45 sig_type=std_logic lab=BN6}
C {lab_pin.sym} 1510 -1360 3 0 {name=p46 sig_type=std_logic lab=BN_MSB}
C {gnd.sym} 1740 -1360 0 0 {name=l4 lab=GND}
C {lab_pin.sym} 1720 -2020 3 1 {name=p47 sig_type=std_logic lab=B1}
C {lab_pin.sym} 1690 -2020 3 1 {name=p48 sig_type=std_logic lab=B2}
C {lab_pin.sym} 1660 -2020 3 1 {name=p49 sig_type=std_logic lab=B3}
C {lab_pin.sym} 1630 -2020 3 1 {name=p50 sig_type=std_logic lab=B4}
C {lab_pin.sym} 1600 -2020 3 1 {name=p51 sig_type=std_logic lab=B5}
C {lab_pin.sym} 1570 -2020 3 1 {name=p52 sig_type=std_logic lab=B6}
C {lab_pin.sym} 1510 -2020 3 1 {name=p53 sig_type=std_logic lab=B_MSB}
C {gnd.sym} 1740 -2020 2 1 {name=l5 lab=GND}
C {vsource.sym} 250 -2250 0 0 {name=V1 value=1.2 savecurrent=false}
C {gnd.sym} 250 -2200 0 0 {name=l6 lab=GND}
C {lab_pin.sym} 250 -2300 0 0 {name=p56 sig_type=std_logic lab=VDDL}
C {vsource.sym} 360 -2250 0 0 {name=V2 value="dc 0 ac 0 PULSE(0 1.2 \{comparator_delay\} 10p 10p \{T_algo_PW\} \{T_algo\})" savecurrent=false}
C {gnd.sym} 360 -2200 0 0 {name=l7 lab=GND
value="dc 0 ac 0 PULSE(0 1.2 comparator_delay 10p 10p T_algo_PW T_algo)"}
C {lab_pin.sym} 360 -2300 0 0 {name=p57 sig_type=std_logic lab=clk_comp}
C {vsource.sym} 250 -2390 0 0 {name=V3 value=1.65 savecurrent=false}
C {gnd.sym} 250 -2340 0 0 {name=l8 lab=GND}
C {lab_pin.sym} 250 -2440 0 0 {name=p58 sig_type=std_logic lab=bias}
C {vsource.sym} 360 -2390 0 0 {name=V4 value="dc 0 ac 0 PULSE(0 1.2 0 10p 10p \{T_half\} \{T\})" savecurrent=false}
C {gnd.sym} 360 -2340 0 0 {name=l9 lab=GND
value="dc 0 ac 0 PULSE(0 1.2 comparator_delay 10p 10p T_algo_PW T_algo)"}
C {lab_pin.sym} 360 -2440 0 0 {name=p59 sig_type=std_logic lab=clk_samp}
C {vsource.sym} 220 -1940 0 0 {name=V5 value=1.3 savecurrent=false}
C {gnd.sym} 220 -1890 0 0 {name=l10 lab=GND}
C {lab_pin.sym} 220 -1990 0 0 {name=p60 sig_type=std_logic lab=vin_neg}
C {vsource.sym} 360 -2100 0 0 {name=V6 value="dc 0 ac 0 PULSE(0 1.2 \{DAC_delay\} 10p 10p \{DAC_PW\} \{T\})" savecurrent=false}
C {gnd.sym} 360 -2050 0 0 {name=l11 lab=GND
value="dc 0 ac 0 PULSE(0 1.2 comparator_delay 10p 10p T_algo_PW T_algo)"}
C {vsource.sym} 220 -2090 0 0 {name=V7 value=2 savecurrent=false}
C {gnd.sym} 220 -2040 0 0 {name=l12 lab=GND}
C {lab_pin.sym} 220 -2140 0 0 {name=p62 sig_type=std_logic lab=vin_pos}
C {iopin.sym} 360 -2150 2 0 {name=p61 lab=dac_clk}
C {lab_pin.sym} 1230 -2710 1 0 {name=p63 sig_type=std_logic lab=VDDL}
C {gnd.sym} 1230 -2480 0 0 {name=l13 lab=GND}
C {lab_pin.sym} 1120 -2620 0 0 {name=p64 sig_type=std_logic lab=Op}
C {lab_pin.sym} 1120 -2560 0 0 {name=p65 sig_type=std_logic lab=Om}
C {lab_pin.sym} 1430 -2590 2 0 {name=p66 sig_type=std_logic lab=clk_algo}
C {capa.sym} 1400 -2540 0 0 {name=C1
m=1
value=20f
footprint=1206
device="ceramic capacitor"}
C {code_shown.sym} 1860 -1470 0 0 {name=MODEL only_toplevel=true
format="tcleval( @value )"
value=".lib cornerMOSlv.lib mos_tt
.lib cornerCAP.lib cap_typ
.lib cornerMOShv.lib mos_tt
.lib cornerRES.lib res_typ
.lib cornerDIO.lib dio_tt
"}
C {code_shown.sym} 2160 -1460 0 0 {name=NGSPICE only_toplevel=true 
value="
.param temp=27
.param T = 1u
.param T_half = T/2
.param T_algo = T/16
.param T_algo_delay = T/10
.param T_algo_PW = T/32
.param DAC_delay = 0.99*T
.param DAC_PW = T/20
.param comparator_delay = 0.328*T

.control
op
tran 1u 8u 
let vin_diff = v(Vin_pos) - v(Vin_neg)
let comp_diff = v(op)- v(om)
write sar_adc_test.raw
.endc
"

}
C {launcher.sym} 2630 -1920 0 0 {name=h5
descr="load waves" 
tclcommand="xschem raw_read $netlist_dir/sar_adc_test.raw tran"
}
C {lab_pin.sym} 1540 -1360 3 0 {name=p67 sig_type=std_logic lab=BN7}
C {lab_pin.sym} 1540 -2020 3 1 {name=p68 sig_type=std_logic lab=B7}
C {lab_pin.sym} 1700 -1000 2 0 {name=p69 sig_type=std_logic lab=B7}
C {iopin.sym} 1700 -800 0 0 {name=p70 lab=D7}
C {lab_pin.sym} 1700 -840 2 0 {name=p71 sig_type=std_logic lab=BN7}
C {capacitor_bank/cdac.sym} 1640 -1580 0 0 {name=x2}
C {capacitor_bank/cdac.sym} 1640 -1800 2 1 {name=x3}
C {comparator/dynamic_comparator.sym} 2250 -1690 0 0 {name=x5}
C {switch_array/switch_array.sym} 1780 -1360 0 0 {name=x6}
C {switch_array/switch_array.sym} 1780 -2020 2 1 {name=x7}
C {nand_gate/schematic/nand_gate.sym} 1290 -2580 0 0 {name=x4}
C {digital_algo/8sar_logic.sym} 1400 -890 0 0 {name=adut
dut=dut
d_cosim_model= d_cosim
model= ../../ihp_8bit/xschem/digital_algo/sar_logic.so}
C {digital_algo/adc_bridge1.sym} 1240 -930 0 0 {name=A1
adc=adc1
adc_bridge_model=adc_bridge
in_low=0.4
in_high=0.6
}
C {digital_algo/adc_bridge1.sym} 1240 -910 0 0 {name=A2
adc=adc1
adc_bridge_model=adc_bridge
in_low=0.4
in_high=0.6
}
C {digital_algo/adc_bridge1.sym} 1240 -890 0 0 {name=A3
adc=adc1
adc_bridge_model=adc_bridge
in_low=0.4
in_high=0.6
}
C {digital_algo/adc_bridge1.sym} 1240 -870 0 0 {name=A4
adc=adc1
adc_bridge_model=adc_bridge
in_low=0.4
in_high=0.6
}
C {digital_algo/adc_bridge1.sym} 1240 -850 0 0 {name=A5
adc=adc1
adc_bridge_model=adc_bridge
in_low=0.4
in_high=0.6
}
C {digital_algo/dac_bridge1.sym} 1550 -1120 0 0 {name=A6
dac=dac1
dac_bridge_model=dac_bridge
out_low=0
out_high=1.2
}
C {digital_algo/dac_bridge1.sym} 1550 -1100 0 0 {name=A7
dac=dac1
dac_bridge_model=dac_bridge
out_low=0
out_high=1.2
}
C {digital_algo/dac_bridge1.sym} 1550 -1080 0 0 {name=A8
dac=dac1
dac_bridge_model=dac_bridge
out_low=0
out_high=1.2
}
C {digital_algo/dac_bridge1.sym} 1550 -1060 0 0 {name=A9
dac=dac1
dac_bridge_model=dac_bridge
out_low=0
out_high=1.2
}
C {digital_algo/dac_bridge1.sym} 1550 -1040 0 0 {name=A10
dac=dac1
dac_bridge_model=dac_bridge
out_low=0
out_high=1.2
}
C {digital_algo/dac_bridge1.sym} 1550 -1020 0 0 {name=A11
dac=dac1
dac_bridge_model=dac_bridge
out_low=0
out_high=1.2
}
C {digital_algo/dac_bridge1.sym} 1550 -1000 0 0 {name=A12
dac=dac1
dac_bridge_model=dac_bridge
out_low=0
out_high=1.2
}
C {digital_algo/dac_bridge1.sym} 1550 -980 0 0 {name=A13
dac=dac1
dac_bridge_model=dac_bridge
out_low=0
out_high=1.2
}
C {digital_algo/dac_bridge1.sym} 1550 -960 0 0 {name=A14
dac=dac1
dac_bridge_model=dac_bridge
out_low=0
out_high=1.2
}
C {digital_algo/dac_bridge1.sym} 1550 -940 0 0 {name=A15
dac=dac1
dac_bridge_model=dac_bridge
out_low=0
out_high=1.2
}
C {digital_algo/dac_bridge1.sym} 1550 -920 0 0 {name=A16
dac=dac1
dac_bridge_model=dac_bridge
out_low=0
out_high=1.2
}
C {digital_algo/dac_bridge1.sym} 1550 -900 0 0 {name=A17
dac=dac1
dac_bridge_model=dac_bridge
out_low=0
out_high=1.2
}
C {digital_algo/dac_bridge1.sym} 1550 -880 0 0 {name=A18
dac=dac1
dac_bridge_model=dac_bridge
out_low=0
out_high=1.2
}
C {digital_algo/dac_bridge1.sym} 1550 -860 0 0 {name=A19
dac=dac1
dac_bridge_model=dac_bridge
out_low=0
out_high=1.2
}
C {digital_algo/dac_bridge1.sym} 1550 -840 0 0 {name=A20
dac=dac1
dac_bridge_model=dac_bridge
out_low=0
out_high=1.2
}
C {digital_algo/dac_bridge1.sym} 1550 -820 0 0 {name=A21
dac=dac1
dac_bridge_model=dac_bridge
out_low=0
out_high=1.2
}
C {digital_algo/dac_bridge1.sym} 1550 -800 0 0 {name=A22
dac=dac1
dac_bridge_model=dac_bridge
out_low=0
out_high=1.2
}
C {digital_algo/dac_bridge1.sym} 1550 -780 0 0 {name=A23
dac=dac1
dac_bridge_model=dac_bridge
out_low=0
out_high=1.2
}
C {digital_algo/dac_bridge1.sym} 1550 -760 0 0 {name=A24
dac=dac1
dac_bridge_model=dac_bridge
out_low=0
out_high=1.2
}
C {digital_algo/dac_bridge1.sym} 1550 -740 0 0 {name=A25
dac=dac1
dac_bridge_model=dac_bridge
out_low=0
out_high=1.2
}
C {digital_algo/dac_bridge1.sym} 1550 -720 0 0 {name=A26
dac=dac1
dac_bridge_model=dac_bridge
out_low=0
out_high=1.2
}
C {digital_algo/dac_bridge1.sym} 1550 -700 0 0 {name=A27
dac=dac1
dac_bridge_model=dac_bridge
out_low=0
out_high=1.2
}
C {digital_algo/dac_bridge1.sym} 1550 -680 0 0 {name=A28
dac=dac1
dac_bridge_model=dac_bridge
out_low=0
out_high=1.2
}
C {digital_algo/dac_bridge1.sym} 1550 -660 0 0 {name=A29
dac=dac1
dac_bridge_model=dac_bridge
out_low=0
out_high=1.2
}
C {blocks/bootstrapped_sw/bs_switch_hv.sym} 1250 -1610 0 0 {name=x8}
C {blocks/logic_elements/inverter_hv/inverter_hv.sym} 920 -1500 0 0 {name=x10}
C {blocks/level_shifter/level_shifter.sym} 580 -1630 0 0 {name=x11}
C {gnd.sym} 860 -1420 0 0 {name=l14 lab=GND}
C {gnd.sym} 780 -1550 0 0 {name=l15 lab=GND}
C {vsource.sym} 140 -2250 0 0 {name=V8 value=3.3 savecurrent=false}
C {gnd.sym} 140 -2200 0 0 {name=l16 lab=GND}
C {lab_pin.sym} 140 -2300 0 0 {name=p72 sig_type=std_logic lab=VDDH}
C {lab_pin.sym} 1780 -2000 1 0 {name=p55 sig_type=std_logic lab=VDDL}
C {lab_pin.sym} 2180 -1830 1 0 {name=p33 sig_type=std_logic lab=VDDL}
C {lab_pin.sym} 1780 -1380 2 0 {name=p54 sig_type=std_logic lab=VDDL}
C {lab_pin.sym} 1180 -890 0 0 {name=p3 sig_type=std_logic lab=VDDL}
C {lab_pin.sym} 780 -1670 2 0 {name=p40 sig_type=std_logic lab=VDDH}
C {lab_pin.sym} 580 -1670 0 0 {name=p73 sig_type=std_logic lab=VDDL}
C {lab_pin.sym} 880 -1560 2 0 {name=p74 sig_type=std_logic lab=VDDH}
C {lab_pin.sym} 1090 -1660 2 0 {name=p75 sig_type=std_logic lab=VDDH}
C {gnd.sym} 1330 -1810 2 1 {name=l3 lab=GND}
C {lab_pin.sym} 550 -1830 2 0 {name=p37 sig_type=std_logic lab=clk_samp}
C {blocks/bootstrapped_sw/bs_switch_hv.sym} 1250 -1770 2 1 {name=x1}
C {blocks/logic_elements/inverter_hv/inverter_hv.sym} 920 -1880 2 1 {name=x9}
C {blocks/level_shifter/level_shifter.sym} 580 -1750 2 1 {name=x12}
C {gnd.sym} 860 -1960 2 1 {name=l17 lab=GND}
C {gnd.sym} 780 -1830 2 1 {name=l18 lab=GND}
C {lab_pin.sym} 780 -1710 0 1 {name=p38 sig_type=std_logic lab=VDDH}
C {lab_pin.sym} 580 -1710 2 1 {name=p76 sig_type=std_logic lab=VDDL}
C {lab_pin.sym} 880 -1820 0 1 {name=p77 sig_type=std_logic lab=VDDH}
C {lab_pin.sym} 1090 -1720 0 1 {name=p78 sig_type=std_logic lab=VDDH}
