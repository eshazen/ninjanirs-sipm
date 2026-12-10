
e = 0.1;
$fn = 32;
mm = 25.4;

gap = 0.005*mm;

plate_wid = 80;
plate_len = 54;
plate_thk = 6;

pcb_wid = 2.5*mm;
pcb_len = 1.3*mm;
pcb_thk = 1.6;

pcb_dx = 9.5;
pcb_dy = 12;

peg_dx = pcb_dx-0.1*mm;
peg_dy = pcb_dy-0.1*mm;

peg_spc_x = 2.7*mm;
peg_spc_y = 1.5*mm;
peg_dia = 0.125 * mm - gap;
peg_taper = 0.1;
peg_len = 5;

module jig() {

  difference() {
    cube( [plate_wid, plate_len, plate_thk]);
    translate( [pcb_dx-gap, pcb_dy-gap, plate_thk-pcb_thk])
      cube( [pcb_wid+gap, pcb_len+gap, pcb_thk+e]);
  }

  translate( [0, 0, plate_thk-e]) {
    translate( [peg_dx, peg_dy, 0]) {
      cylinder( h=peg_len, d1=peg_dia, d2=peg_dia-peg_taper);
      translate( [peg_spc_x, peg_spc_y, 0])
      	cylinder( h=peg_len, d1=peg_dia, d2=peg_dia-peg_taper);
    }
  }
}

// need to mirror since we're interested in the bottom side only
//mirror( [1,0,0]) jig();
jig();
