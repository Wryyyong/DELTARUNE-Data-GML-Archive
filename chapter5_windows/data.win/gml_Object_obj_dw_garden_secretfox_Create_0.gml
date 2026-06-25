event_inherited();
can_interact = false;
con = 0;
timer = 0;
bromide_muted = false;
__silhouette = 5450;
anchor_x = xstart;
anchor_y = ystart;
offsetx = 0;
offsety = 0;
showtail = false;
canshowtail = true;
yoffset = -10;
fromsun = false;
eatspeed = 1;
image_xscale = 2;
image_yscale = 2;
image_speed = 0.25;
watering_cans = false;
pickup_cooldown = 0;
startx = 0;
starty = 0;
target_object = -4;
fromtile = -4;
tile_layer = -4;
fromasset = -4;

assign_target = function(arg0) {
	target_object = arg0;
	offsetx = 0.5 * (target_object.bbox_right - target_object.bbox_left);
	offsety = 0.5 * (target_object.bbox_bottom - target_object.bbox_top);
	anchor_x = xstart + offsetx;
	anchor_y = ystart + offsety;
};

x_lerp = -4;
y_lerp = -4;
had_manual_check = -1;

on_press = function() {
	if (!held)
		exit;

	if (pickup_cooldown > 0)
		exit;

	scr_debug_print(string(global.facing));

	if (global.facing == 3 && scr_trigcheck("no_throw_left"))
		exit;

	if (global.facing == 1 && scr_trigcheck("no_throw_right"))
		exit;

	if (global.facing == 2 && scr_trigcheck("no_throw_up"))
		exit;

	if (global.facing == 0 && scr_trigcheck("no_throw_down"))
		exit;

	pickup_cooldown = 2;
	event_user(1);

	if (global.facing == 1) {
		anchor_x = obj_mainchara.bbox_right + 32;
		anchor_y = obj_mainchara.bbox_bottom - 20;
	}

	if (global.facing == 0) {
		anchor_x = obj_mainchara.x + (0.5 * obj_mainchara.sprite_width);
		anchor_y = obj_mainchara.bbox_bottom;
	}

	if (global.facing == 3) {
		anchor_x = obj_mainchara.bbox_left - 32;
		anchor_y = obj_mainchara.bbox_bottom - 20;
	}

	if (global.facing == 2) {
		anchor_x = obj_mainchara.x + (0.5 * obj_mainchara.sprite_width);
		anchor_y = obj_mainchara.bbox_bottom - 60;
	}

	scr_jump_to_point(anchor_x, anchor_y, 12, 6);
	con = 100;
	timer = 2;
};

shroom = -4;

appear = function(arg0) {
	if (con != 0)
		exit;

	var nearest_shroom = -4;
	var nearest_dist = mushroom_detection_range;
	var target = 711;

	if (watering_cans)
		target = 357;

	if (x < -200)
		x += 10000;

	with (target) {
		if (!targeted || other.manual_check) {
			var dist = point_distance(x, y, other.x, other.y);

			if (dist < nearest_dist) {
				nearest_shroom = id;
				nearest_dist = dist;
			}
		}
	}

	if (x >= -200)
		x -= 10000;

	if (nearest_shroom) {
		con = 1;
		timer = 0;

		if (arg0)
			timer = 15;

		anchor_x = xstart + offsetx;
		anchor_y = ystart + offsety;

		if (nearest_shroom.targeted) {
			with (nearest_shroom.targeted)
				find_new_shroom();
		}

		nearest_shroom.targeted = self;
		shroom = nearest_shroom;
	} else if (anchor_x != (xstart + offsetx) || anchor_y != (ystart + offsety)) {
		anchor_x = xstart + offsetx;
		anchor_y = ystart + offsety;
		con = 1;
		timer = 0;

		if (arg0)
			timer = 15;
	} else if (arg0) {
		con = 1;
		timer = 15;
	}
};

find_new_shroom = function() {
	var nearest_shroom = -4;
	var nearest_dist = mushroom_detection_range;
	var target = 711;

	if (watering_cans)
		target = 1008;

	with (target) {
		if (!targeted) {
			var dist = point_distance(x, y, other.x, other.y);

			if (dist < nearest_dist) {
				nearest_shroom = self;
				nearest_dist = dist;
			}
		}
	}

	if (nearest_shroom) {
		if (con >= 2 && con <= 4) {
			con = 2;
			timer = 0;
		}

		anchor_x = xstart + offsetx;
		anchor_y = ystart + offsety;
		nearest_shroom.targeted = id;
		shroom = nearest_shroom;
	} else {
		anchor_x = xstart + offsetx;
		anchor_y = ystart + offsety;

		if (con >= 2 && con <= 4) {
			con = 100;
			timer = 0;
		}
	}
};

poofframe = -1;
lastx = x;
lasty = y;
fromsun_sound = -4;
fromsun_visible = 0;
parallax_anchor = camerax();
parallaxer = 1;

get_real_x = function() {
	return x + ((camerax() - parallax_anchor) * parallaxer);
};

get_real_y = function() {
	return y + (cameray() * parallaxer);
};
