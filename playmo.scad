
module koppelstange_pin() {
    translate([0, 0, 0]) {
        cylinder(d=7.6, h=1.7, $fn=6);
    }
    translate([0, 0, 0]) {
        cylinder(d=3.8, h=6.1);
    }
    translate([0, 0, 0]) {
        cylinder(d1=3.7, d2=3.4, h=13);
    }
}

module buffer() {
    // buffer
    translate([244/2+10+140+4.5, 68/2, -20]) {
        color([0.7, 0.1, 0.1])
        rotate([0, 90, 0]) {
            translate([0, 0, 9]) {
                cylinder(d=8, h=10, center=true);
            }
            translate([0, 0, 13]) {
                cylinder(d=17.5, h=2.9, center=true);
            }
        }
    }
    translate([244/2+10+140+4.5, -68/2, -20]) {
        color([0.7, 0.1, 0.1])
        rotate([0, 90, 0]) {
            translate([0, 0, 9]) {
                cylinder(d=8, h=10, center=true);
            }
            translate([0, 0, 13]) {
                cylinder(d=17.5, h=2.9, center=true);
            }
        }
    }
}

module tuer_hole(width=40, height=80, radius=4, frame=1.9) {
    i_radius = radius - frame;
    hull() {
        translate([-width/2+radius/2+frame/2, 10, radius/2+frame/2]) {
            rotate([90, 0, 0]) {
                cylinder(d=i_radius, h=20);
            }
        }
        translate([width/2-radius/2-frame/2, 10, radius/2+frame/2]) {
            rotate([90, 0, 0]) {
                cylinder(d=i_radius, h=20);
            }
        }
        translate([-width/2+radius/2+frame/2, 10, height-radius/2-frame/2]) {
            rotate([90, 0, 0]) {
                cylinder(d=i_radius, h=20);
            }
        }
        translate([width/2-radius/2-frame/2, 10, height-radius/2-frame/2]) {
            rotate([90, 0, 0]) {
                cylinder(d=i_radius, h=20);
            }
        }
    }
    if (height >= 80) {
        translate([width/2 + 3, 10, 5]) {
            rotate([90, 0, 0]) {
                cylinder(d=3.2, h=520);
            }
        }
        translate([width/2 + 3, 10, 5 + 25]) {
            rotate([90, 0, 0]) {
                cylinder(d=3.2, h=20);
            }
        }
        translate([-width/2 - 3, 10, 5]) {
            rotate([90, 0, 0]) {
                cylinder(d=3.2, h=520);
            }
        }
        translate([-width/2 - 3, 10, 5 + 25]) {
            rotate([90, 0, 0]) {
                cylinder(d=3.2, h=20);
            }
        }
    }
}

module tuer(width=40, height=80, radius=4, frame=1.9) {
    i_radius = radius - frame;
    difference() {
        hull() {
            translate([-width/2+radius/2, 3.6/2, radius/2]) {
                rotate([90, 0, 0]) {
                    cylinder(d=radius, h=3.6);
                }
            }
            translate([width/2-radius/2, 3.6/2, radius/2]) {
                rotate([90, 0, 0]) {
                    cylinder(d=radius, h=3.6);
                }
            }
            translate([-width/2+radius/2, 3.6/2, height-radius/2]) {
                rotate([90, 0, 0]) {
                    cylinder(d=radius, h=3.6);
                }
            }
            translate([width/2-radius/2, 3.6/2, height-radius/2]) {
                rotate([90, 0, 0]) {
                    cylinder(d=radius, h=3.6);
                }
            }
        }
    }
}


module rad(size=43, frei=0) {
    difference() {
        union() {
            color([0.9, 0.9, 0.9])
            if (frei == 0) {
                rotate([90, 0, 0]) {
                    cylinder(d=size, h=1);
                    cylinder(d1=size, d2=size-5.5, h=2.8);
                }
            } else {
                rotate([90, 0, 0]) {
                    cylinder(d=size-5.5, h=2.8);
                }
            }
            difference() {
                color([0.9, 0.9, 0.9])
                rotate([90, 0, 0]) {
                    cylinder(d=size-5.5, h=7.8);
                }
                rotate([90, 0, 0]) {
                    cylinder(d=size-5.5-7.2, h=7.9);
                }
            }
            if (size > 40) {
                color([1, 0, 0])
                for (i = [0 : 7]) {
                    rotate([0, i * 360 / 16, 0]) {
                        translate([0, -5, 0]) {
                            cube([size-10, 3, 1], center=true);
                        }
                    }
                }
                rotate([0, 45, 0]) {
                    color([1, 0, 0])
                    difference() {
                        hull() {
                            translate([0, -5, 0]) {
                                rotate([90, 0, 0]) {
                                    cylinder(d=9, h=2.8);
                                }
                            }
                            translate([8.5, -5, 0]) {
                                rotate([90, 0, 0]) {
                                    cylinder(d=7, h=2.8);
                                }
                            }
                        }
                    }
                }
            } else {
                color([1, 0, 0])
                for (i = [0 : 3]) {
                    rotate([0, i * 360 / 8, 0]) {
                        translate([0, -5, 0]) {
                            cube([size-10, 3, 1], center=true);
                        }
                    }
                }
                translate([0, -5, 0]) {
                    rotate([90, 0, 0]) {
                        cylinder(d=7, h=2.8);
                    }
                }
            }
        }

        rotate([90, 0, 0]) {
            cylinder(d=3, h=28, center=true);
        }
        if (size > 40) {
            rotate([0, 45, 0]) {
                translate([8.5, -5, 0]) {
                    rotate([90, 0, 0]) {
                        cylinder(d=3.6, h=14, center=true);
                    }
                }
            }
        }
    }
}

module achse(size=43, frei=0) {
    rotate([90, 0, 0]) {
        color([0.7, 0.7, 0.7])
        cylinder(d=2.9, h=56, center=true);
    }
    translate([0, -39/2, 0]) {
        rad(size, frei);
    }
    translate([0, 39/2, 0]) {
        rotate([-180, 0, 0]) {
            rad(size, frei);
        }
    }
}


module bremse() {
    difference() {
        translate([9, -3, 0]) {
            rotate([90, 0, 0]) {
                cylinder(d=30, h=4, center=true);
            }
        }
        translate([0, -3, 0]) {
            rotate([90, 0, 0]) {
                cylinder(d=39, h=6, center=true);
            }
        }
        translate([0, -3, 20]) {
            cube([50, 6, 20], center=true);
        }
        translate([0, -3, -20]) {
            cube([50, 6, 20], center=true);
        }
    }
    translate([23, -3, 12]) {
        cube([4, 2, 30], center=true);
    }
    translate([23, 1.5, 18]) {
        cube([4, 7, 18], center=true);
    }

    // nieten
    translate([23, -4, 0]) {
        rotate([90, 0, 0]) {
            cylinder(d=2, h=3, center=true);
        }
    }
    translate([23, -3.5, 10]) {
        rotate([90, 0, 0]) {
            cylinder(d=2, h=2, center=true);
        }
    }
    translate([23, -3.5, 15]) {
        rotate([90, 0, 0]) {
            cylinder(d=2, h=2, center=true);
        }
    }
    translate([23, -3.5, 20]) {
        rotate([90, 0, 0]) {
            cylinder(d=2, h=2, center=true);
        }
    }
}

module antrieb() {
    translate([0, 0, 0]) {
        color([0.4, 0.4, 0.4])
        cube([165, 35, 38], center=true);
    }
    color([0.4, 0.4, 0.4])
    hull() {
        translate([0, 0, 38/2+1-20]) {
            cube([165+4, 10.8, 2], center=true);
        }
        translate([0, 0, 38/2+1-10]) {
            cube([165, 10.8, 2], center=true);
        }
    }
    translate([73/2, 0, -38/2+10]) {
        achse();
    }
    translate([-73/2, 0, -38/2+10]) {
        achse();
    }
}

module griff() {
    translate([0, -5, 0]) {
        cylinder(d=3.6, h=25, center=true);
    }
    translate([0, -5, -12.5]) {
        sphere(d=3.6);
    }
    translate([0, -5, 12.5]) {
        sphere(d=3.6);
    }
    translate([0, 5, -12.5]) {
        rotate([90, 0, 0]) {
            cylinder(d=3.6, h=10);
        }
    }
    translate([0, 5, 12.5]) {
        rotate([90, 0, 0]) {
            cylinder(d=3.6, h=10);
        }
    }
}

module leiter() {
    translate([0, 0, -24]){
        cube([2, 7.8, 24]);
    }
    translate([0+33, 0, -24]){
        cube([2, 7.8, 24]);
    }
    translate([0, 0, 0]){
        cube([35, 7.8, 2]);
    }
    translate([0, -1, -12]){
        cube([35, 8.8, 2]);
    }
    translate([0, -1, -24]){
        cube([35, 8.8, 2]);
    }
}

module kasten() {
    color([0.3, 0.3, 0.3])
    difference() {
        translate([0, 0, 0]) {
            cube([40, 15, 20], center=true);
        }
        translate([0, 0, 1.5]) {
            cube([40-3, 15-3, 20], center=true);
        }
    }
    color([0.3, 0.3, 0.3])
    translate([0, 7, 0]) {
        cube([40-4, 2, 20-4], center=true);
    }
    color([0.5, 0.5, 0.5])
    translate([0, 8, 4]) {
        cube([9, 3, 3], center=true);
    }
}

module tank() {
    size = 15;
    width = 15;
    color([0.4, 0.4, 0.4])
    translate([0, 0, -size/2-2]) {
        rotate([90, 0, 0]) {
            cylinder(d=size, h=width, center=true);
        }
        translate([0, -width/2, 0]) {
            scale([1, 0.5, 1]) {
                sphere(d=size);
            }
        }
        translate([0, width/2, 0]) {
            scale([1, 0.5, 1]) {
                sphere(d=size);
            }
        }
    }

    color([0.7, 0.7, 0.7])
    translate([0, -width/2+3, -size/4]) {
        cube([size, 4, size/2+4], center=true);
    }
    color([0.7, 0.7, 0.7])
    translate([0, width/2-3, -size/4]) {
        cube([size, 4, size/2+4], center=true);
    }
}


module grill(width=40, height=80, radius=4, frame=1.1) {
    i_radius = radius - frame;
    difference() {
        hull() {
            translate([-width/2+radius/2, 3.6/2, radius/2]) {
                rotate([90, 0, 0]) {
                    cylinder(d=radius, h=3.6);
                }
            }
            translate([width/2-radius/2, 3.6/2, radius/2]) {
                rotate([90, 0, 0]) {
                    cylinder(d=radius, h=3.6);
                }
            }
            translate([-width/2+radius/2, 3.6/2, height-radius/2]) {
                rotate([90, 0, 0]) {
                    cylinder(d=radius, h=3.6);
                }
            }
            translate([width/2-radius/2, 3.6/2, height-radius/2]) {
                rotate([90, 0, 0]) {
                    cylinder(d=radius, h=3.6);
                }
            }
        }
        hull() {
            translate([-width/2+radius/2+frame/2, 10, radius/2+frame/2]) {
                rotate([90, 0, 0]) {
                    cylinder(d=i_radius, h=20);
                }
            }
            translate([width/2-radius/2-frame/2, 10, radius/2+frame/2]) {
                rotate([90, 0, 0]) {
                    cylinder(d=i_radius, h=20);
                }
            }
            translate([-width/2+radius/2+frame/2, 10, height-radius/2-frame/2]) {
                rotate([90, 0, 0]) {
                    cylinder(d=i_radius, h=20);
                }
            }
            translate([width/2-radius/2-frame/2, 10, height-radius/2-frame/2]) {
                rotate([90, 0, 0]) {
                    cylinder(d=i_radius, h=20);
                }
            }
        }
    }

    translate([0, -0.5, height-6]) {
        rotate([-15, 0, 0]) {
            cube([29, 3, 3], center=true);
        }
    }
    translate([0, -0.5, height-6-6]) {
        rotate([-15, 0, 0]) {
            cube([29, 3, 3], center=true);
        }
    }
    translate([0, -0.5, height-6-6-6]) {
        rotate([-15, 0, 0]) {
            cube([29, 3, 3], center=true);
        }
    }
}


module schiene() {
    translate([0, 47.5/2, -59.7]){
        translate([0, 0, 2/2]){
            cube([600, 7, 2], center=true);
        }
        translate([0, 0, 8.5/2]){
            cube([600, 1.9, 8.5], center=true);
        }
        translate([0, 0, 3/2+5.5]){
            cube([600, 3.5, 3], center=true);
        }
    }
    translate([0, -47.5/2, -59.7]){
        translate([0, 0, 2/2]){
            cube([600, 7, 2], center=true);
        }
        translate([0, 0, 8.5/2]){
            cube([600, 1.9, 8.5], center=true);
        }
        translate([0, 0, 3/2+5.5]){
            cube([600, 3.5, 3], center=true);
        }
    }
    for (i = [0 : 22]) {
        translate([i*27-300, 0, -64]){
            cube([11.5, 88.5, 8.8], center=true);
        }
    }
}
