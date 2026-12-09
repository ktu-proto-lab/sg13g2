v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
B 2 620 -870 1420 -470 {flags=graph
y1=-0.033
y2=1.3
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=-1.8604137e-05
x2=0.0004206032
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
node=vo
color=4
dataset=-1
unitx=1
logx=0
logy=0
}
B 2 620 -460 1420 -60 {flags=graph
y1=0
y2=1.3
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=-1.8604137e-05
x2=0.0004206032
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
node=vin
color=4
dataset=-1
unitx=1
logx=0
logy=0
}
N 300 -490 300 -430 {lab=GND}
N 60 -430 60 -400 {lab=clk}
N 60 -340 60 -320 {lab=GND}
N 60 -570 60 -540 {lab=vin}
N 60 -480 60 -460 {lab=GND}
N 530 -570 540 -570 {lab=vo}
N 220 -570 260 -570 {lab=vin}
N 60 -710 60 -680 {lab=vdd}
N 60 -620 60 -600 {lab=GND}
N 430 -490 430 -420 {lab=clk}
N 360 -490 360 -420 {lab=vdd}
N 530 -480 530 -440 {lab=GND}
N 530 -570 530 -540 {lab=vo}
N 470 -570 530 -570 {lab=vo}
C {devices/code_shown.sym} 10 -40 0 0 {name=MODEL only_toplevel=true
format="tcleval( @value )"
value=".lib cornerMOSlv.lib mos_tt
.lib $::SG13G2_MODELS/cornerCAP.lib cap_typ
"}
C {devices/code_shown.sym} 0 -250 0 0 {name=NGSPICE
only_toplevel=true
value="
.control
save all
tran 1u 1.024m
set wr_singlescale
set wr_vecnames
write test_bootstrap.raw
wrdata vout_data.txt v(vo)
.endc
" }
C {vsource.sym} 60 -370 0 0 {name=V1 value="PULSE(0 5 0 10p 10p 0.5u 3u)"}
C {gnd.sym} 60 -320 0 1 {name=l2 lab=GND}
C {lab_pin.sym} 60 -430 0 0 {name=p1 sig_type=std_logic lab=clk}
C {vsource.sym} 60 -510 0 0 {name=V2 value="SIN(0.6 0.6 12.695e3 0 0 0)"}
C {gnd.sym} 60 -460 0 1 {name=l3 lab=GND}
C {lab_pin.sym} 60 -570 0 0 {name=p2 sig_type=std_logic lab=vin}
C {iopin.sym} 540 -570 0 0 {name=p3 lab=vo}
C {lab_pin.sym} 220 -570 0 0 {name=p4 sig_type=std_logic lab=vin}
C {vsource.sym} 60 -650 0 0 {name=V3 value=1.2}
C {gnd.sym} 60 -600 0 1 {name=l4 lab=GND}
C {lab_pin.sym} 60 -710 0 0 {name=p5 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 430 -420 0 0 {name=p6 sig_type=std_logic lab=clk}
C {lab_pin.sym} 360 -420 0 0 {name=p7 sig_type=std_logic lab=vdd}
C {gnd.sym} 300 -430 0 1 {name=l5 lab=GND}
C {launcher.sym} 470 -160 0 0 {name=h5
descr="load waves" 
tclcommand="xschem raw_read $netlist_dir/test_bootstrap.raw tran"
}
C {capa.sym} 530 -510 0 0 {name=C1
m=1
value=7p
footprint=1206
device="ceramic capacitor"}
C {gnd.sym} 530 -440 0 1 {name=l1 lab=GND}
C {/home/laos_b7/Anal/IHP-AnalogAcademy/modules/module_3_8_bit_SAR_ADC/mano/bootstrap_switch.sym} 350 -480 0 0 {name=x1}
