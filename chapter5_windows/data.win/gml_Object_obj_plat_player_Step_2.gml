event_inherited();

if (!targetmode && autodepth)
	scr_plat_depthcast();

with (foreground_marker) {
	visible = 0;

	if (other.use_foreground_marker) {
		if (other.sprite_index == spr_kris_plat_slash_air) {
			sprite_index = spr_kris_plat_slash_air_foreground;
			visible = other.visible;
		}

		if (other.sprite_index == spr_kris_plat_slash_ground) {
			sprite_index = spr_kris_plat_slash_ground_foreground;
			visible = other.visible;
		}

		if (visible) {
			x = other.x;
			y = other.y;
			image_xscale = other.image_xscale;
			image_yscale = other.image_yscale;
			image_index = other.image_index;
			image_speed = 0;
			depth = other.depth - 12000;
		}
	}
}

if (instance_exists(obj_petalwing))
	petaldrain = 0;
else
	petaldrain = 0;

with (collision_rectangle(x - 20, y - 20, x + 20, y + 20, obj_doorparent, 0, 0)) {
	if (doorAllowPlatmode && plat_adjusted) {
		event_user(9);
		global.start_in_platmode = sign(other.image_xscale);

		if (other.dashing)
			global.start_in_dashmode = sign(other.image_xscale);
	}
}

if (bg == 1) {
	with (obj_backgrounderparent)
		event_user(0);
}

if (grounded)
	launched = false;
