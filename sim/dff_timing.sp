* Post-layout (PEX) clock-to-Q of dff
* pin order from dff.pex.netlist: GND VDD CLK RESET D Q
.prot
.inc '/usr/local/cds/FreePDK45/ncsu_basekit/models/hspice/hspice_nom.include'
.inc 'dff.pex.netlist'
.unpr

.param pvdd=1.1
.temp 27
.option post

* supply, 5 fF load, flip-flop
vdd vdd 0 pvdd
cl q 0 5f
xdff 0 vdd clk reset d q dff

* 2 GHz clock, 20 ps edges, 50% duty: rising edges (50%) at 0.5n, 1.0n, 1.5n, 2.0n, ...
vclk clk 0 pulse(0 pvdd 0.49n 20p 20p 230p 500p)
* reset high at start to clear the flop, low by 0.22n
vrst reset 0 pwl(0 pvdd 0.2n pvdd 0.22n 0)
* D rises at 0.75n (latched high at the 1.0n edge), falls at 1.75n (latched low at the 2.0n edge)
vd d 0 pwl(0 0 0.74n 0 0.76n pvdd 1.74n pvdd 1.76n 0)

.tran 1p 3n

* clock-to-Q, CLK 50% -> Q 50%
.measure tran tcq_high trig v(clk) val='pvdd/2' td=0.9n rise=1 targ v(q) val='pvdd/2' td=0.9n rise=1
.measure tran tcq_low  trig v(clk) val='pvdd/2' td=1.9n rise=1 targ v(q) val='pvdd/2' td=1.9n fall=1

.end
