global.interact = 1;
cam = scr_getcam();
x = cam.x;
y = cam.y;

with (obj_writer) {
	if (scr_getmsgno() == 5)
		other.con = 1;

	if (scr_getmsgno() == 7)
		other.con = 2;

	if (scr_getmsgno() == 8)
		other.con = 3;
}

if (con < 0) {
	if (wascon != con)
		constart();

	wascon = con;
	yelcol = 0;
	enddist = 300;
}

if (con == 0) {
	if (wascon != con)
		constart();

	wascon = con;
	transitiontimer++;
	var targdist = 290;
	enddist = lerp(transitiondist, targdist, clamp01(transitiontimer / 300));
	targyelcol = 4369;
	yelcol = merge_color(wasyelcol, targyelcol, clamp01(transitiontimer / 300));
}

if (con == 1) {
	if (wascon != con)
		constart();

	wascon = con;
	transitiontimer++;
	var targdist = 200;
	enddist = lerp(transitiondist, targdist, clamp01(transitiontimer / 90));
	targyelcol = 5140;
	yelcol = merge_color(wasyelcol, targyelcol, clamp01(transitiontimer / 90));
}

if (con == 2) {
	if (wascon != con)
		constart();

	wascon = con;
	transitiontimer++;
	var targdist = 100;
	enddist = lerp(transitiondist, targdist, clamp01(transitiontimer / 200));
	targyelcol = 14392;
	yelcol = merge_color(wasyelcol, targyelcol, clamp01(transitiontimer / 200));
}

if (con == 3) {
	if (wascon != con)
		constart();

	wascon = con;
	transitiontimer++;
	var targdist = -50;
	enddist = lerp(transitiondist, targdist, clamp01(transitiontimer / 200));
	targyelcol = 65535;
	yelcol = merge_color(wasyelcol, targyelcol, clamp01(transitiontimer / 120));
}

timer++;
angleoffset -= 1;

if ((timer % 10) == 0) {
	with (scr_marker_fancy(0, 0, 5804)) {
		dad = other;
		index = other.timer / 10;
		angleinit = 0;
		angleprev = 0;
		daddy = other;
		depth = other.depth - 100;
		mydepth = depth;
		dist = 480;
		angledif = 0;
		timer = 0;
		endtime = 120;

		draw_func = function() {
			timer++;
			var startdist = 800;
			var enddist = dad.enddist;
			depth = lerp(mydepth, mydepth + 100, timer / endtime);
			dist = lerp_out_cubic(startdist, 0, timer / endtime);
			var distprog = scr_xprog(dist, startdist, enddist, true);
			angledif = lerp(0, -120, timer / endtime);
			var _scale = lerp_out_cubic(2, 0, timer / endtime);
			var blend = merge_color(dad.yelcol, c_black, lerp_in_quad(0, 1, distprog));

			for (var i = 0; i < 5; i++) {
				var _x = dad.cam.x + 320 + lengthdir_x(dist, dad.angleoffset + angledif + ((i / 5) * 360));
				var _y = dad.cam.y + 240 + lengthdir_y(dist, dad.angleoffset + angledif + ((i / 5) * 360));
				var _ang = point_direction(_x, _y, dad.cam.x + 320, dad.cam.y + 240) + 22;
				draw_sprite_ext(spr_battleui_preshear, index + i, _x, _y, _scale, _scale, _ang, blend, 1);
			}

			if (timer >= endtime)
				instance_destroy();
		};
	}
}
