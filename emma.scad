$fn=64;

include <playmo.scad>


module rahmen() {
    translate([-68, 0, -15]) {
        cube([3, 66, 24], center=true);
    }
    translate([-4.5, 0, -15]) {
        cube([3, 66, 24], center=true);
    }
    translate([-68/2-3, -28, -4]) {
        cube([68, 10, 3], center=true);
    }
    translate([-68/2-3, 28, -4]) {
        cube([68, 10, 3], center=true);
    }
    translate([-70/2, 0, -32]) {
        cube([70, 45, 11], center=true);
    }
}



module pfeife() {
    translate([-7, 0, 18]) {
        cylinder(d1=4, d2=3, h=27);
    }
    translate([-7, 0, 36]) {
        cylinder(d=5, h=1.6);
    }
    translate([-7, 0, 40]) {
        cylinder(d=5, h=1.2);
    }
    translate([-7, 0, 44]) {
        cylinder(d1=5, d2=0.5, h=4);
    }
}

module kessel() {
    translate([0, 0, 0]) {
        rotate([0, -90, 0]) {
            cylinder(d=49, h=70);
        }
    }
    translate([0, 0, 0]) {
        rotate([0, -90, 0]) {
            cylinder(d=51, h=7);
        }
    }
    translate([-15, 0, 0]) {
        rotate([0, -90, 0]) {
            cylinder(d=51, h=7);
        }
    }
    translate([-49, 0, 0]) {
        rotate([0, -90, 0]) {
            cylinder(d=51, h=7);
        }
    }
    translate([-65, 0, 0]) {
        rotate([0, -90, 0]) {
            cylinder(d=51, h=7);
        }
    }
    // deckel-vorne
    translate([-71, 0, 0]) {
        rotate([0, -90, 0]) {
            cylinder(d2=2, d1=50, h=12);
        }
    }
    // mittel-turm
    translate([-36, 0, 17]) {
        cylinder(d1=35, d2=24, h=20);
    }
    translate([-36, 0, 38]) {
        scale([1.0, 1.0, 0.58]) {
            sphere(d=27);
        }
    }
}

module schornstein() {
    translate([-60.5, 0, 24]) {
        cylinder(d=8, h=72);
    }
    translate([-60.5, 0, 37]) {
        cylinder(d=10, h=5);
    }
    translate([-60.5, 0, 62]) {
        cylinder(d=10, h=5);
    }
    translate([-60.5, 0, 85]) {
        cylinder(d=10, h=5);
    }
    translate([-60.5, 0, 92]) {
        cylinder(d1=8, d2=12, h=4);
    }
    translate([-60.5, 0, 28]) {
        sphere(d=12);
    }
}

module gelaender() {
    translate([-62.5, -30, -3]) {
        cylinder(d=3, h=11.5);
    }
    translate([-31.5, -30, -3]) {
        cylinder(d=3, h=11.5);
    }
    translate([-7.5, -30, -3]) {
        cylinder(d=3, h=11.5);
    }
    translate([-2, -30, 6.5]) {
        rotate([0, -90, 0]) {
            cylinder(d=2, h=69);
        }
    }
}

module kabine() {
    translate([21, 0, -33]) {
        cube([42, 64, 2], center=true);
    }
    translate([41, 0, -31]) {
        cube([4, 64, 6], center=true);
    }
    translate([50, 0, -28.4]) {
        rotate([0, -5, 0]) {
            cube([15, 64, 2], center=true);
        }
    }
    translate([56.5, 0, -11]) {
        cube([2, 64, 34], center=true);
    }
}

module locomotive() {
    color([1, 0.5, 0.5]) {

        translate([-12, 0, -37]) {
            antrieb();
        }
        scale([1.4, 1.4, 1.4]) {
            rahmen();
            kessel();
            schornstein();
            kabine();
            gelaender();
            mirror([0, 1, 0]) {
                gelaender();
            }
            pfeife();


            translate([-13, -4, 28])
            rotate([90, 0, -90])
            scale([75, 75, 75]) {
        //        import("scan.stl");
            }

        }
    }
}

locomotive();


