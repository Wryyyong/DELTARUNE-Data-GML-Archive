con = -1;
customcon = 0;
_ferris_wheel = instance_create(100, 110, obj_town_mid_ferris_wheel);

with (_ferris_wheel) {
	depth = 100000;
	init();
}

var collider = instance_create(80, 50, obj_solidblockLight);

with (collider) {
	image_xscale = 9;
	image_yscale = 2;
}

blackall = scr_dark_marker(-10, -200, spr_pixel_white);
blackall.image_xscale = 999;
blackall.image_yscale = 999;
blackall.depth = 100;
blackall.image_blend = c_black;
blackall.image_alpha = 0;
var ferris_readable = instance_create(140, 66, obj_readable_room1);

with (ferris_readable) {
	extflag = "w_ferris";
	image_xscale = 6;
}

var stand_readable = instance_create(110, 110, obj_readable_room1);

with (stand_readable) {
	extflag = "w_ferris";
	image_xscale = 2;
}

show_convo = function(arg0) {
	switch (arg0) {
		case "w_ferris":
			con = 10;

			if (scr_flag_get(1735) >= 2)
				con = 50;

			break;
	}
};
