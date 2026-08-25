if (!init)
	init = 1;

timer++;

if (con == 1) {
	open_lerp = ease_out_quad(timer / 25, 0, 1, 1);

	if ((timer % 6) == 1) {
		for (var i = -1; i <= 1; i += 2) {
			with (instance_create(x + (0.5 * sprite_width) + (i * open_lerp * 50 * image_xscale), y + sprite_height, obj_animation)) {
				sprite_index = spr_dust2;
				vspeed = -2;
				depth = other.depth - 1;
				scr_darksize();
				image_speed = 0.5;
			}
		}

		snd_play(snd_wing, 0.9, 0.4);
	}

	if (timer == 25) {
		con = 2;
		global.interact = 0;

		with (doorsolid)
			instance_destroy();
	}
}

if (con == 4 && !d_ex()) {
	global.interact = 0;
	con = 5;
	scr_delay_var("con", 0, 1);
}
