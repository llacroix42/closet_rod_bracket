// Closet rod bracket prototype. All dimensions in mm.
// Installed coordinates: X horizontal, Y vertical, Z out from panel.
/* [Output] */
part = "bracket"; // [bracket,peg_test,cradle_test]
side_print = true;
/* [Dimensions] */
rod_d = 27.4;
cradle_height = 25;
wall = 6;
projection = 28;
plate_t = 3.2;
plate_w = 40;
plate_h = 56;
peg_d = 4.9;
peg_length = 10;
peg_spacing = 32;
floor_y = -5.2; // lower peg at y=0; floor below it
screw_y = 12;
screw_d = 5.5;
head_d = 9.5;
head_angle = 82;
gusset_w = 12;
gusset_drop = 8;
$fn=96;
eps=0.02;
r=rod_d/2;
cy=floor_y+r;
plate_bottom=-17;
module plate(){
 hull() for(x=[-plate_w/2+5,plate_w/2-5],y=[plate_bottom+5,plate_bottom+plate_h-5]) translate([x,y,0]) cylinder(r=5,h=plate_t);
}
module pins(){
 for(y=[0,peg_spacing]) translate([0,y,-peg_length]) union(){
 cylinder(d1=peg_d-0.7,d2=peg_d,h=0.7);
 translate([0,0,0.7-eps]) cylinder(d=peg_d,h=peg_length-0.7+2*eps);
 }
}
module profile(rad){
 union(){translate([0,cy]) circle(r=rad); translate([-rad,cy]) square([2*rad,cradle_height-r]);}
}
module cradle(depth){
 translate([0,0,plate_t-eps]) linear_extrude(height=depth+eps) difference(){
 intersection(){profile(r+wall);translate([-50,-50]) square([100,50+floor_y+cradle_height]);}
 profile(r);
 }
}
module gusset(){
 // triangular rib beneath the cradle, overlapping both solids
 hull(){
 translate([-gusset_w/2,floor_y-wall-gusset_drop,plate_t-eps]) cube([gusset_w,gusset_drop+1,1]);
 translate([-gusset_w/2,floor_y-wall+0.5,projection-2]) cube([gusset_w,1.5,2]);
 }
}
module screw_cut(){
 depth=(head_d-screw_d)/2/tan(head_angle/2);
 translate([0,screw_y,-eps]) cylinder(d=screw_d,h=plate_t+2*eps);
 translate([0,screw_y,plate_t-depth]) cylinder(d1=screw_d,d2=head_d+eps,h=depth+eps);
}
module bracket(){difference(){union(){plate();pins();cradle(projection-plate_t);gusset();} screw_cut();}}
module peg_test(){union(){translate([-6,-5,0]) cube([12,peg_spacing+10,plate_t]);pins();}}
module output(){if(part=="bracket") bracket();else if(part=="peg_test") peg_test();else cradle(8);}
// Side orientation puts peg axes and cradle projection in layer plane.
if(side_print) rotate([0,90,0]) output(); else output();
