event_inherited();
var box_distance_x = abs(x - obj_growtangle.x) - (40 * alphamod);
var box_distance_y = abs(y - obj_growtangle.y) - (40 * alphamod);
var maxdist = clamp(max(box_distance_x, box_distance_y), 0, 80);
var can_done = true;

with (obj_aqua_enemy) {
	if (fight_type != "solo")
		can_done = false;
}

if (can_done) {
	if (global.turntimer <= 240 && !done) {
		scr_script_delayed(scr_lerpvar, 180, "alphamult", alphamult, 0, 60);
		scr_var_delay("active", false, 180);
		scr_lerpvar("speed", speed, 0, 180);
		scr_lerpvar("spinspeed", spinspeed, 0, 180);
		done = true;
	}
}

if (!looplocked)
	image_alpha = scr_approach(image_alpha, 1 - (maxdist * 0.0125), 0.022222222222222223) * alphamult;

if (x > (obj_growtangle.x + 300)) {
	looplocked = false;
	active = true;
	x -= 600;
}

if (x < (obj_growtangle.x - 300)) {
	looplocked = false;
	active = true;
	x += 600;
}

if (y > (obj_growtangle.y + 300)) {
	looplocked = false;
	active = true;
	y -= 600;
}

if (y < (obj_growtangle.y - 300)) {
	looplocked = false;
	active = true;
	y += 600;
}
