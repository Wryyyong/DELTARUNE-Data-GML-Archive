depth = 96541;
cool_blue = merge_colour(c_blue, c_aqua, 0.5);
surf = surface_create(500, 200);
pitch = 1;
crttimer = 0;
crt_glitch = 0;
chromStrength = 0.25;

with (instance_create(x + 28, y + 234, obj_interactable)) {
	sprite_index = spr_pixel_white;
	image_xscale = 16;
	image_yscale = 10;
	visible = 0;

	on_interact = function() {
		if (instance_number(obj_dentalchew) < 100) {
			instance_create(irandom_range(x + 20, x + 460), obj_kikky_screen.y, obj_dentalchew);

			if (irandom(6) < 1)
				snd_play(snd_kikkyspace, 0.6, random_range(0.9, 1));
		}
	};
}
