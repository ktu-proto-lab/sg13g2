v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 300 40 320 40 {lab=GND}
N 320 40 320 60 {lab=GND}
N -40 290 -40 310 {lab=GND}
N 300 0 320 0 {lab=Out_p}
N 300 20 320 20 {lab=Out_n}
N 0 -120 0 -100 {lab=GND}
N -0 -40 -0 -20 {lab=#net1}
N -40 80 -40 250 {lab=Clk_c}
N -40 80 -0 80 {lab=Clk_c}
N -160 140 -160 160 {lab=GND}
N -280 140 -280 160 {lab=GND}
N -160 60 -0 60 {lab=Vn}
N -160 60 -160 80 {lab=Vn}
N -280 40 -0 40 {lab=Vp}
N -280 40 -280 80 {lab=Vp}
C {gnd.sym} 320 60 0 0 {name=l1 lab=GND}
C {vsource.sym} -40 280 0 0 {name=V3 value="pulse(3.3 0 1n 1n 1n 5n 10n)" savecurrent=false}
C {gnd.sym} -40 310 0 0 {name=l5 lab=GND}
C {lab_wire.sym} 320 0 0 1 {name=p1 sig_type=std_logic lab=Out_p}
C {lab_wire.sym} 320 20 0 1 {name=p2 sig_type=std_logic lab=Out_n}
C {lab_wire.sym} -40 150 0 0 {name=p3 sig_type=std_logic lab=Clk_c}
C {lab_wire.sym} -10 40 0 0 {name=p4 sig_type=std_logic lab=Vp}
C {lab_wire.sym} -10 60 0 0 {name=p5 sig_type=std_logic lab=Vn}
C {vsource.sym} 0 -70 2 0 {name=V1 value=3.3 savecurrent=false}
C {gnd.sym} 0 -120 2 0 {name=l4 lab=GND}
C {vsource.sym} -160 110 0 0 {name=V4 value="dc 1.65" savecurrent=false}
C {gnd.sym} -160 160 0 0 {name=l2 lab=GND}
C {vsource.sym} -280 110 0 0 {name=V5 value="dc 1.65" savecurrent=false}
C {gnd.sym} -280 160 0 0 {name=l3 lab=GND}
C {comparator_2026-12-07.sym} 150 40 0 0 {name=x1}
C {devices/code_shown.sym} -280 400 0 0 {name=MODEL only_toplevel=true
format="tcleval( @value )"
value="
.lib $::SG13G2_MODELS/cornerCAP.lib cap_typ
.lib $::SG13G2_MODELS/cornerMOShv.lib mos_tt_mismatch

"}
C {devices/code_shown.sym} -270 630 0 0 {name=NGSPICE only_toplevel=true
value="

R_vsubs x1.vsubs 0 1
.param mm_ok=1

.control

shell mkdir -p ~/simulations/results
shell mkdir -p ~/simulations/scripts
shell cp ~/ktu-proto-lab/sg13g2/comparator_200mhz_3.3v/scripts/plot_comparator_signals.py ~/simulations/scripts/

set num_threads=8

* ================= Settings =================
let nmc  = 200         $ Monte Carlo runs per dV step
let vcm  = 1.65        $ input common mode (0 or 1.65)
let vdd  = 3.3         $ comparator output supply
let vth  = 0.5*vdd     $ minimum output split for a valid decision
let pol  = -1          $ out_p goes LOW in first decision

shell echo 'temp_C  dV_V  result  fail_run' > ~/sens_100mhz.txt

* ================= Sweep =================
foreach tc -45 27 125
  foreach dv 1e-3 1.5e-3 2e-3 2.5e-3 3e-3

    * input levels (same convention as original)
    if vcm < 0.1
      let vh = vcm + $dv
      let vl = vcm
    else
      let vh = vcm
      let vl = vcm - $dv
    end

    set last_dv = $dv
    let fail = 0
    let run  = 0

    dowhile run < nmc
      let seedv = run + 1
      setseed $&seedv
      mc_source
      option temp = $tc

      * 100 MHz clock: V3 high = reset, V3 low = evaluate (4.4-10, 14.4-20 ns)
      alter @V3[pulse] = [ 0 3.3 0 0.2n 0.2n 4n 10n ]
      alter @V4[pwl] = [ 0 $&vh 2.5n $&vh 2.501n $&vl 12.5n $&vl 12.501n $&vh 22.5n $&vh ]
      alter @V5[pwl] = [ 0 $&vl 2.5n $&vl 2.501n $&vh 12.5n $&vh 12.501n $&vl 22.5n $&vl ]

      tran 50p 22n
      meas tran iavg AVG i(V1) FROM=10n TO=20n

      * sample both outputs at the end of each evaluation phase
      meas tran p1 FIND v(out_p) AT=9.6n
      meas tran n1 FIND v(out_n) AT=9.6n
      meas tran p2 FIND v(out_p) AT=19.6n
      meas tran n2 FIND v(out_n) AT=19.6n
      let d1 = pol*(p1 - n1)
      let d2 = pol*(p2 - n2)

      if d1 < vth | d2 > -vth
        let fail = 1
        break
      end
      let run = run + 1
    end

    if fail eq 0
      echo 'T=' $tc 'C  dV=' $dv 'V  PASS (' $&nmc 'runs)'
      echo $tc $dv PASS - >> ~/sens_100mhz.txt
      break
    else
      echo 'T=' $tc 'C  dV=' $dv 'V  FAIL at run' $&run '(d1=' $&d1 'd2=' $&d2 ')'
      echo $tc $dv FAIL $&run >> ~/sens_100mhz.txt
    end

  end

  * ===== Save + plot last transient at -45 C =====
  if $tc eq -45
    wrdata ~/simulations/results/plot_m45.data v(vp) v(vn) v(clk_c) v(out_p) v(out_n)
    echo 'Comparator output vs. clock @ 100MHz, -45 C, dV=' $last_dv 'V (PEX)' > ~/simulations/results/plot_m45.meta
    echo 'Time (ns)' >> ~/simulations/results/plot_m45.meta
    echo 'Voltage (V)' >> ~/simulations/results/plot_m45.meta
    echo 'vp,vn,clk_c,out_p,out_n' >> ~/simulations/results/plot_m45.meta
    shell python3 ~/simulations/scripts/plot_comparator_signals.py ~/simulations/results/plot_m45.data &
  end

  * ===== Save + plot last transient at +125 C =====
  if $tc eq 125
    wrdata ~/simulations/results/plot_125.data v(vp) v(vn) v(clk_c) v(out_p) v(out_n)
    echo 'Comparator output vs. clock @ 100MHz, 125 C, dV=' $last_dv 'V (PEX)' > ~/simulations/results/plot_125.meta
    echo 'Time (ns)' >> ~/simulations/results/plot_125.meta
    echo 'Voltage (V)' >> ~/simulations/results/plot_125.meta
    echo 'vp,vn,clk_c,out_p,out_n' >> ~/simulations/results/plot_125.meta
    shell python3 ~/simulations/scripts/plot_comparator_signals.py ~/simulations/results/plot_125.data &
  end

end

echo 'Done. Results:'
shell cat ~/sens_100mhz.txt

.endc

"}
