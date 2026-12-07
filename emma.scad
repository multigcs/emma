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




module kessel() {
    translate([0, 0, 0]) {
        rotate([0, -90, 0]) {
            cylinder(d=67, h=98);
        }
    }
    translate([0, 0, 0]) {
        rotate([0, -90, 0]) {
            cylinder(d=71, h=10);
        }
    }
    translate([-21, 0, 0]) {
        rotate([0, -90, 0]) {
            cylinder(d=71, h=10);
        }
    }
    translate([-69, 0, 0]) {
        rotate([0, -90, 0]) {
            cylinder(d=71, h=10);
        }
    }
    translate([-91, 0, 0]) {
        rotate([0, -90, 0]) {
            cylinder(d=71, h=10);
        }
    }
    // deckel-vorne
    translate([-99, 0, 0]) {
        rotate([0, -90, 0]) {
            cylinder(d2=2, d1=50, h=12);
        }
    }
    // mittel-turm
    translate([-50, 0, 24]) {
        cylinder(d1=49, d2=36, h=28);
    }
    translate([-50, 0, 53]) {
        scale([1.0, 1.0, 0.58]) {
            sphere(d=38);
        }
    }
}

module schornstein() {
    translate([-84.5, 0, 34]) {
        cylinder(d=11, h=101);
    }
    translate([-84.5, 0, 52]) {
        cylinder(d=14, h=5);
    }
    translate([-84.5, 0, 87]) {
        cylinder(d=14, h=5);
    }
    translate([-84.5, 0, 119]) {
        cylinder(d=14, h=5);
    }
    translate([-84.5, 0, 129]) {
        cylinder(d1=11, d2=17, h=7);
    }
    translate([-84.5, 0, 39]) {
        sphere(d=17);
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

module kabine_vorne() {
    translate([2, 0, -20]) {
        rotate([0, -5, 0]) {
            cube([2, 87, 50], center=true);
        }
    }

    translate([-5.1, 0, 61.7]) {
        rotate([0, -5, 0]) {
            cube([2, 87, 10], center=true);
        }
    }

}

module kabine_seite() {
    translate([3, -44, 10]) {
        rotate([0, -5, 0]) {
            cube([9, 2, 115], center=true);
        }
    }
    translate([56, -44, 10]) {
        rotate([0, 3.6, 0]) {
            cube([9, 2, 115], center=true);
        }
    }
    translate([30, -44, -22]) {
        cube([50, 2, 50], center=true);
    }

    translate([68, -44, -16]) {
        cube([24, 2, 48], center=true);
    }
}

module kabine() {
    translate([29, 0, -46]) {
        cube([59, 90, 2], center=true);
    }
    translate([57, 0, -43]) {
        cube([4, 90, 6], center=true);
    }
    translate([70, 0, -40]) {
        rotate([0, -5, 0]) {
            cube([21, 90, 2], center=true);
        }
    }
    translate([80, 0, -15]) {
        cube([2, 90, 48], center=true);
    }
}

module pfeife() {
    translate([-14, 0, 24]) {
        cylinder(d1=6, d2=4, h=38);
    }
    translate([-14, 0, 51]) {
        cylinder(d=7, h=2);
    }
    translate([-14, 0, 56]) {
        cylinder(d=7, h=2);
    }
    translate([-14, 0, 61]) {
        cylinder(d1=7, d2=1, h=6);
    }
}

module locomotive() {
    color([1, 0.5, 0.5]) {

        translate([-12, 0, -37]) {
            antrieb();
        }
        scale([1.4, 1.4, 1.4]) {
            rahmen();
            gelaender();
            mirror([0, 1, 0]) {
                gelaender();
            }
        }


        kabine();
        schornstein();
        kessel();
        kabine_vorne();
        kabine_seite();
        mirror([0, 1, 0]) {
            kabine_seite();
        }
        
pfeife();


        translate([56.5, 0, 22]) {
            cube([10, 10, 75], center=true);
        }


    }
}

locomotive();



        scale([1.4, 1.4, 1.4]) {
            translate([-13, -4, 28])
            rotate([90, 0, -90])
            scale([75, 75, 75]) {
//                import("scan.stl");
            }
        }